Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF57606A31A
	for <linux-amlogic@archiver.kernel.org>; Thu, 24 Dec 2026 06:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rj7hlCBv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbuuhbFp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cBwvyQn6eyOH5K3VJrl5mUTRA84kz4Czz3piD3Tgpk0=; b=Rj7hlCBvrSjfHO3esMHbhl5AzK
	Dmug7NdmL73nwzpoWrprE7fP3zBS5Aesy1xhU5QJ05Vlcp0/0WqSgTwhEeLEt2cCtKX0jvpkodUcX
	wta5vdv6egMjPU3V4bLoo4zKdUKNMiGShWKdGj5uwZUdggf/OGJlCU4dJLMONB2nPy7Ey+9xlt0E0
	FrieBTrZjjbPBymDxG6XIHRGpD4DQ6aJ1hPvy04fKa23OzW+bIDun3E/LPHb523pjxbi9BShDmmfS
	QiVyb7eqLPV01/Vb+JgFOhjkFM1kL6cJURLVyqcXC7Q+I9oacpknWQ8/YiZPROEqV/72tdkQdMXOw
	SW8vpFkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgcV1-0000000Ea0t-3bYX;
	Thu, 24 Dec 2026 06:40:27 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgcUv-0000000EZzU-3tug
	for linux-amlogic@lists.infradead.org;
	Thu, 24 Dec 2026 06:40:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0AFF3612B3;
	Thu, 24 Dec 2026 06:40:21 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798094420;
	b=KOlpXVZ113fL7y24A6Ts1virUOAonrhmgiXVbADUspPp9hDkLNnOxqc61SNmQgAbGzuc
	 TcqyCKmXYXcLh5nKVbBMXluZFk357bS9NX5CXtFCJ0DTOqs2rQIMbSwoVNjkVkThmgnj/
	 FyUnXRqJ6+uqKa6tLHjq76OqZ1n2Y0xeVjdci1Rm3DsFHDSQczGSBut9fztUZm82svQwf
	 cI1u1w0fnNl12XGntC2zqt9SMXwB+xNtUCZXAw/Q1FW+PCsf4c88MDNrmHFpPIdB1DqyM
	 0IjLQbDw8/pBjEJeSYmIjRZxEzgd16+4R+BxwaUG4PavfWqW5TU6y0C1ajMAlwuq18w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798094420;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UYZ7DWG22uSvUZD4soQau+tkHy5WI2TDITSnCiI+jCo=;
	b=N//88R0Bg4Qbp9KuDCJqbusdseox8XgI4EMZyrCX58ZpN3nTxIgZ02vJjx2zZdtcuSFd
	 aq8Ut9CiEclQQTCvy2/K83CFDDQ++2y/rUEa7iMJSUwFvUhaLZedlxapoYvUpjc+E151j
	 lFO3kHIVCcD5RHZV1PNyLUA73Dn6k1qcPPHEWbGi2SaW30MLgnwVM27GCQHBtMAdPGjmo
	 BKA+eKusI84fPPFrC2PGrzZR/IyXoOR2Y2wcm6rzzXAM0SXblhjb9ZSTj5m5RPUqegCyu
	 9SohR5PVBfFx0skVzP4vbwP0nRJBJEYIci6GtNsrXA7WdgXL6VV55T8RZSraUFoE8gQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 334CB1F000DA;
	Thu, 24 Dec 2026 06:40:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798094420;
	bh=UYZ7DWG22uSvUZD4soQau+tkHy5WI2TDITSnCiI+jCo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FbuuhbFp3eGD04Ysn424R8F7Se996njS7nwuPT7SxgNeX0WtvQycejgC+b6BgnQgh
	 ceoJ61UvFBdedV58jW8mTiOBQkIkv4flwFaNo7qn/AnwSH4ycISZR5boGpKBG99m9g
	 RNdJiV/O+vvakuV4oL+3+si2W0ngZwmUJHgYeHZRpQC0DfyWG4nR4rUwVBuBIg+mWi
	 xzV/yiMoX51RBBEuYh33G6ssAj5RvVM3GY4FsAC3p0bPcvM92gbo4r167U6otJ/zbn
	 LwHf25CtuBEPThr5INT7iJL0vvtKwuhy04RohQb/Yn+EQ42drcaTU05dVoSVJDNgU+
	 5SIHZMLPRPL0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B77FB57384;
	Thu, 24 Dec 2026 06:40:19 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Thu, 24 Dec 2026 06:40:05 +0000
Subject: [PATCH v8 1/2] dt-bindings: thermal: amlogic: Add A9 thermal
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-a9-thermal-v8-1-a29f54d8c6b9@amlogic.com>
References: <20261224-a9-thermal-v8-0-a29f54d8c6b9@amlogic.com>
In-Reply-To: <20261224-a9-thermal-v8-0-a29f54d8c6b9@amlogic.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798094415; l=1125;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=GjrKob31FA8QVoReKyvXs6DrTJSlzRoquIYpPrA3DFs=;
 b=Rrj5WwVlE4C4GuO9I19uPAzjeu2rVcR4RUp+5ufle5/Dd+rcxSCfxjFZj6nmg3XaGB8Mk6fHX
 La8J3IuCRf+DXYqBiFyJH46oLyjRobh+hYOXrabcAm9Ie2FUm/FYiFg
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: xianwei.zhao@amlogic.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xianwei Zhao <xianwei.zhao@amlogic.com>

Document the thermal controller compatibles for the Amlogic A9 SoC.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
 Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
index d125e92742a0..5d443e5ce6dd 100644
--- a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
@@ -27,6 +27,7 @@ properties:
           - const: amlogic,t7-thermal
       - enum:
           - amlogic,a1-cpu-thermal
+          - amlogic,a9-thermal
           - amlogic,t7-thermal
 
   reg:
@@ -88,7 +89,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: amlogic,t7-thermal
+            enum:
+              - amlogic,a9-thermal
+              - amlogic,t7-thermal
     then:
       properties:
         clocks:

-- 
2.52.0



_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
