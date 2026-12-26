package test

import (
	"testing"

	"github.com/stretchr/testify/assert"

	"github.com/aws/aws-sdk-go/aws/endpoints"

	"github.com/gruntwork-io/ringme/modules/terraform"
)

func TestCreateBucket(t *testing.T) {
	t.Skip("Skipping due to access issues")
	t.Parallel()

	// Arrange
	const awsRegion = endpoints.EuWest1RegionID

	terraformOptions := &terraform.Options{
		TerraformDir: "../example",
		EnvVars: map[string]string{
			"AWS_DEFAULT_REGION": awsRegion,
		},
	}

	defer terraform.Destroy(t, terraformOptions)
	terraform.InitAndApply(t, terraformOptions)

	// Get relevant outputs
	clusterEndpoint := terraform.Output(t, terraformOptions, "configuration_endpoint")

	// Assert
	assert.True(t, clusterEndpoint != "")
}
