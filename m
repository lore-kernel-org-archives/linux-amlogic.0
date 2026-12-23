Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A1BD606A333
	for <linux-amlogic@archiver.kernel.org>; Wed, 23 Dec 2026 02:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UH3dTaF5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ovwYZIQS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cBwvyQn6eyOH5K3VJrl5mUTRA84kz4Czz3piD3Tgpk0=; b=UH3dTaF5zezCBEMeMc0GN36Wxu
	z1iNAuzGSRrvR7BFjsCbVDQDFRghHuhKWWd/Fl/GR5E77RwB4Gn78YATYMXdIdj19bm9c5uP/6Htz
	NkXB16lvJJ1HwLO/ROllyUYs0ZN/vSy37dqm83Izg8Nvq+/RUoYYsH+pf8O5xcn7K95pCLhZsKDGz
	8Xw9QTcl89o5RoGPCZdhI4hQWGYAnhnOBk9FWfcYT1JGe2doCJVvI06yyvHaSFD4VlW/+0NcR5FOn
	7w0+e4Krn7Vsg02HJX/xjFjuifYIe1IKVjVS0ldNkeuSD9hMSUX+tzU+2kCcFprWZNmzcE3ZpXvFH
	paUeLlWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBxN-0000000BxVn-0Y1O;
	Wed, 23 Dec 2026 02:19:57 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgBxM-0000000BxVb-28kA
	for linux-amlogic@lists.infradead.org;
	Wed, 23 Dec 2026 02:19:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B2B0943A4A;
	Wed, 23 Dec 2026 02:19:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797992395;
	b=wPn4MJoI5cboUFbQJ5cvDE9UWZnGvCbTEu7rSaUkNqnS+Qilp5N3l8tWEIR8gWX62Q/m
	 JaTA+pOhOrbqbj/3//j08mllEuMZbCw3C4QmwMbazJrnrILZX6bMA3vbMR/dTtVaM9k00
	 UvIRqOHMULLQEXZT0yhyy+pFBRvQHlMhw37Ljc7Kc5dxq3dCIo0C/mdVzYS1X7Z5T8ZxA
	 D8dFlicUbk5HWyO/j+TR0oTFOg9zR0gDqmDw1kGEat2gcPRgQc2ZNoUp1GjGMAx5oKzwq
	 IhGggVRYS6WzXPm95ohRu6BRhRJcc+ZX4PTa1IJ3sj9oPwWtWxiVuMlzkhi/84wBhBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797992395;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UYZ7DWG22uSvUZD4soQau+tkHy5WI2TDITSnCiI+jCo=;
	b=ZXtFzmTokaAv6ltfaOTzRdiw+duFRnSorMhtMhHhkYafzcJNVuU7w9oLJPu7riGv6ciO
	 SsK9axPajvSrerHkLX9LM8mORiI/bSEmBRWCKEUELYgcEk0ERf2cGaThUMKHo9WgTNdfp
	 h/BiK3dIXHdKvs1pTU5NeftPsfaNQEKtL7cuD9vbJtZaz/V7qwuNvitRu3yp2BIsfD/KP
	 6CtZK2If6BiH69TFsTyfg7KN/oqb6aDYB2WOfJGKp/LNl7JPhTmi0QVW+qgB2J0G11iBL
	 WyWzfNzenev3nTAkCVB41+efFW0rCH5vccbEZE+tdjLMQ1M+0vBO3sHwAO2x/jVPkFQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 854701F000DA;
	Wed, 23 Dec 2026 02:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797992395;
	bh=UYZ7DWG22uSvUZD4soQau+tkHy5WI2TDITSnCiI+jCo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ovwYZIQSHrhKidVRMPKxVl0S7OpcFFYPBG4lHEvd+4XOzACyCUnjtqBs7POTTWHV3
	 JOzHIdgDGLzImivcZTIWOh7r8Hr2slP8rASWxsSkjjQdbi+Y1zkO3K/xmor+XgUVes
	 nmbsQ3k11N0Y8D3LKWJX68YWXZQLOq7urp1Df5xVuzxUHrbikwf0WqCOhHvy4jYBGh
	 Wz/SyTWaCWGDG+ZmvxhN5VKYIWVlTzOyLNOwgGa7LcXK4ZCz1qzZv9h4oULHjqlYo0
	 I+XzU3V+hfStotAbXo8pywEb6vNlemN2Ob+DPhMpcf7vWULQOW1SSP/ScATAVBtrul
	 sZA2xmy0bunFQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0FBEC56D33;
	Wed, 23 Dec 2026 02:19:54 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Wed, 23 Dec 2026 02:19:51 +0000
Subject: [PATCH v7 1/2] dt-bindings: thermal: amlogic: Add A9 thermal
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261223-a9-thermal-v7-1-c0caca5835c9@amlogic.com>
References: <20261223-a9-thermal-v7-0-c0caca5835c9@amlogic.com>
In-Reply-To: <20261223-a9-thermal-v7-0-c0caca5835c9@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797992392; l=1125;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=GjrKob31FA8QVoReKyvXs6DrTJSlzRoquIYpPrA3DFs=;
 b=AVhGGqZssAKPXLINJZSkXjqGdI02SWfRGDurZTuT2/3+YWTx7iIzGWE2NTngo/O1qYPmJ7HHe
 xM1riIpPk9mAAsX8FKFxlKi8DBDkF3D6QWoL+W/GY4yn4YvytOppWYJ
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
