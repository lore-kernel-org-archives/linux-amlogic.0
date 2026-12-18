Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9AFF606A332
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 02:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qUnZ8WIo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEOas/vG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MI1oX5GNgQH1lvnW5q3YMwQdleM5syAmWyyymKYu48o=; b=qUnZ8WIonWVZ8rFIeTj68/yciM
	8z22pYMTgetYLJvsb1bZg/iygQ+WDc8Oru3ensvkdQkPi3bQqznsJKIPMMpxElT+b45RMhxAFgldB
	Ur9C3E4OIdlDNtidYZmBi6tQjToC6hhxXsHCgEU4d3M+Mx81MWu4XMQEAUs/ctobk4Z9o3IDcuBfX
	M+r9JtZfwVa9CPtaug8p3fQSFiV6P8II5qszayviGKC9M+MEdGghEGNsI0/jcepOz4RYSxokUF3ak
	FkCqC7vQF+Tys1WRZ1bTw5SaCt+UqKp9QJlQzSPTK7Mei4z/oqf8VaX/SzejJI99zYQaCZtC/LAiC
	knU902XA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNdk-000000010ok-0CzB;
	Fri, 18 Dec 2026 02:24:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNdi-000000010oC-3E0e
	for linux-amlogic@lists.infradead.org;
	Fri, 18 Dec 2026 02:24:10 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3814A60D3D;
	Fri, 18 Dec 2026 02:24:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797560649;
	b=lFLQtftTbUv19DEGM7iSIKrYeiH/T1gNlVaDYowS9UgHSuUhZLbprspjTmbxQ1nKDEvV
	 vqKE64nSmDQfN/ULG3G4l/Z5+CJLXNFQqcQ7GXlfeGR1GDNdopuor0685GP6++j+TaiEz
	 H//r26k2UWjIoC2AC3FP1bXDVMhZ1T5OoQWnv4sg9MGWR45o+oD7B2Ai7q5m5n94z1A8T
	 BGqZl7SjY+ANf7vQOFXUDaVvi6pAHx/bYPvMAxO6a1J5vuktel01ZTbQhUeAmhGtErSoQ
	 eTZGQYX8jteERW9obCSFNF5dJ/xr4zHYdUclDLoCNOkOVglSpIkA86owP3qUl6zeFcw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797560649;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JRKFOocVSfcJDKOks3ro+SNISiAjT4t6gAmVccGlit8=;
	b=JqEDMNao7f4rQVHLw7BUL7Zb3Dc7eWRPocPJkMdCcnYu2qFlwdJ6UT3y4Q+10OFuX/6Z
	 RCQb8mfWgaM96PZ1eP3pGns+xZmJZ/Z+KaoYlucoe33GuwD8wKN0D7yB1O58OKcS/2Z7c
	 JeOLi0aF0eQwTV/7Z+gNVeIAOnvvdB5h0QUF9huVPHYNT0Yrm4bY2lUL0EZ2XkYgVIFwJ
	 aQsw7/rKEAAmA36MF2uuYObwNm1ksR0u+CXudxwO01XNlPb2tahb9nz9OAPd9hCiUVIfc
	 5NBpbDa6n3TZpb43c0u6WC6QRL95Ld5qcrPqlgNKy+saB797Ppk5qtR4wU1Lu8qEtNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 159C81F000DB;
	Fri, 18 Dec 2026 02:24:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797560649;
	bh=JRKFOocVSfcJDKOks3ro+SNISiAjT4t6gAmVccGlit8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aEOas/vGyLtW32yQ21EeInIhZHr/buLYBZlzHHW1j/hVTmA4vLy/+eDBDPSO7Yzo9
	 YBXSinlyfnm8f7nDDfPAT8nAmZPQN3+b3RcHpwru5P/XtCkhZei9hbdJ4VXAE4ilt2
	 0LEE7W2kJPFPAgvl6PpqN6HCJo2uDJL3oO52/JuP2hyj77I1vabjTV6v3xXAf8XVnM
	 9ZpPY7mbw+sVX3YMb4p4Vj8yJMrLXGhpm9v85hlJGJ2hn59U8hzHLzHzoonHsNRVUB
	 nOz4PvOMWzX5Txfjj6QxuBnc/n9sSZHIhd6IeYxZiuqNh5F7aC3C/LvVm3RPLZaxu7
	 ygveX+HEZG0eg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 933F44228E;
	Fri, 18 Dec 2026 02:24:08 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Date: Fri, 18 Dec 2026 02:24:04 +0000
Subject: [PATCH v6 1/2] dt-bindings: thermal: amlogic: Add A9 thermal
 bindings
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-a9-thermal-v6-1-7e7896eff6c7@amlogic.com>
References: <20261218-a9-thermal-v6-0-7e7896eff6c7@amlogic.com>
In-Reply-To: <20261218-a9-thermal-v6-0-7e7896eff6c7@amlogic.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797560646; l=1127;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=Y8e9QwMEkNm+I8Ugx+tdktreJd/FPjVjHhzjpv82ZBc=;
 b=XtIBWUGmkqufnqzEdQOajTv7gjSsIfHeYMMIPiwTBGxlNzzIwinEYZx/pgXi52vxV3k3u+V1R
 PaSJewLwFbcA9gWKudAnHJ7JfWgFxHkRjGcIfJi83NjaCSAndD4df4z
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index e72cb39ac635..11f00c4e34fa 100644
--- a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
@@ -23,6 +23,7 @@ properties:
           - const: amlogic,g12a-thermal
       - enum:
           - amlogic,a1-cpu-thermal
+          - amlogic,a9-thermal
           - amlogic,t7-thermal
 
   reg:
@@ -84,7 +85,9 @@ allOf:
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
