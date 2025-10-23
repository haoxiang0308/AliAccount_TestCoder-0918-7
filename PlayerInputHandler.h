#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputHandler.generated.h"

/**
 * APlayerInputHandler - Handles player input in Unreal Engine
 */
UCLASS()
class APlayerInputHandler : public APlayerController
{
    GENERATED_BODY()

public:
    APlayerInputHandler();

protected:
    virtual void SetupInputComponent() override;
    virtual void BeginPlay() override;

private:
    // Input functions
    void MoveForward(float Value);
    void MoveRight(float Value);
    void LookUp(float Value);
    void Turn(float Value);
    void Jump();

    // Input mapping context
    class UInputMappingContext* InputMappingContext;
    class UInputAction* MoveForwardAction;
    class UInputAction* MoveRightAction;
    class UInputAction* LookUpAction;
    class UInputAction* TurnAction;
    class UInputAction* JumpAction;
};