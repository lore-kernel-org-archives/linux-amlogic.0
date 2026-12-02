Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000F6606A685
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:07:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L/eSB7mE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6wQwYQH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0wU8yodWKvs8ksf9KJySfneOPtdt06RgQxV8pruJN70=; b=L/eSB7mElbm1soAxf2xfEhWwM8
	urioV06ulQcVt3GMXcdAOTCP0dSBlEJL5Sx3LeCm40u7FvxqA2iXEgxdVqwKupVkh7Y3Escjt3Gh6
	NH+Sq9NemMlQTmVQOVv6mmmQ1GgX+ISPE0uA9hoFPLaU4szji++q6CX27QuIv0o120STUNFpli1RL
	bw1NaKE2fz1+zqzVhEIJyktflBLW8yC+u7svvbYFtEsQNlMqzJOLiToQocCXEdU1UOCYRssudzTpW
	LVfJvIfde2V3wRiBDGfqfb7jK/X0CTf7LlBCXah91GMd54YsJkIn+zDkkNBCzc9m8F/NAkYuS+P/t
	Db8Tkr1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFJ-0000000B0ZD-25Yi;
	Wed, 02 Dec 2026 10:07:29 +0000
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFH-0000000B0Vb-0yd4
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:07:28 +0000
Received: by mail-ej1-x62b.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so2275487666b.1
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206045; x=1796810845; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DiRbfOZjXTGq+9OuGojy3b375mToHkVFIUQk2Gd5mJ4=;
        b=Y6wQwYQHaRXCW1rzYsXak4j1o1JFIvO9qaGq+RRXZcLFRc3sNgFjNkZVqcgxZXENvn
         iECRF9m6VYEi0BxWNNwBTQ3w73ZjaW+S8LrsUqdM+IlonO6eO+DQ2hpkU892PQqfICeI
         6gZWfR0k2VBWZp07XvmM/e2oRnJtpAgPRRwEPpYTyBuPHi/06yelJe6Cz6qUR/7mWSb2
         y+P3fRMZPhBNXBuWCezJQiukP1/czkW0NHtk4SSesVM/hWRM5B8eRJQRD22xAM5DN9q7
         n8nfg/1H9dKMROchxODIsrlHdBCIRHnORvqF/N/PwDnEKgEQThTDeCKjrDBWD7WJYfP2
         dnLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206045; x=1796810845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DiRbfOZjXTGq+9OuGojy3b375mToHkVFIUQk2Gd5mJ4=;
        b=vnuac07Fl60ghcrUgh25NUPXd3qBmzjgz+7ajWRKE1llk4uoBwr29hAhO8FkOnpMMK
         VClfxiJ9flS9rZJjx+q0tr3Py3JeHwS+CYpoQ/J/n29kIQmJbIgI+3S4vVn2Yf7RQ66G
         a2n4qTriKqGV9/TFn37NFBQzFF0zl5pHay/XRfceKnnBjH8/scblPftTGHKyshGZIxA/
         cievXXVfvfzU2/lZHzlUZPCIrvjQgjbnpOd2Ua+89OovGfaWT+sOJtLFsFlNxbyPtrfp
         eTUnzR+e5LbtaGnsPMj2VPCiQG3ev7OuohZwe/PNpO7bGnt0itY0bHrNtgHeV0O1yk91
         gHoQ==
X-Forwarded-Encrypted: i=1; AL+hErHlYq3AazuVLc1tkP7zGCk4byIT2yyEzKIK9um0n5hQlegvgeA074FkfPRAVVqmoRHWoesoUCK21W83pp9V@lists.infradead.org
X-Gm-Message-State: APuU4Z+k7GAbi3Mz/FkE6LabjmKC4gv0JyAiOv9UZUl0/x12M67SQdsw
	+GuSaqkoZHGxye6umrNYXw7Y4lGCm2A334E5X9EXhIGvhB61mXgK2FDdcEf9YX50Ns4=
X-Gm-Gg: AZFdTZeZLwfRkdy4N/Nh2KgufZCq8617Iz37CAyh4Yia2SIRtCtRMQdYxRSXsixXnsd
	V7SWBp1i6cTheAkit80sUROrS3RhkbLTyeTnJFigBPc+vUadLZBzdxPtlFxzO4R9ZVwmXyf4rw8
	4AcKqf7D+soMNqQsJKOdaCDVsiClw9OulXqzHI5STrq9M5tDwJshhnVBiQzu8rVb9LeNu/sKWwV
	uTFiEY1M411X1UoT/ArTzTSm4ez2ltp7jUc5ZFvSH4V5su+i+61gptJqMy6YaU8f+M4CGCSum8F
	BA6K2HqS0kHspbMPfhrGpir6jYsCqXRUFsrE0xC2fF51vZFqb7XYZQepNBv20CvfeETZfhyqe3k
	wvJhIe0teu+3SZ0wC3KmB042r5offq8IKcGrcc8a79ULeu7x83+riWOUuAKF/4an2VFAgV4QweI
	tfxNJikWMn1p+EhPr8aN5eAvJOlmv3Y4nAMDPiT0XtRRVu1tz1HrMusqYAtelmFVuHFhoqLbN6p
	q2C1qMw+OIyc0GRNFVDzi2LnbvBptXnQ+dG9uaAxuZzNCVgDgManFySU+ELUU8hgj0lR0a8/Pe1
	aycw7sXqZffEf8mnXHtGEA+wZnfDn5qNP3ffBHe8hOs39yfx5Lcuu7hqaIMhWolyKeA=
X-Received: by 2002:a17:907:7b8c:b0:c42:4557:4532 with SMTP id a640c23a62f3a-c51317e487bmr3186028466b.5.1796206045011;
        Wed, 02 Dec 2026 02:07:25 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:24 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 01/35] dt-bindings: crypto: amlogic,gxl-crypto: correct clk and interrupt lines
Date: Wed,  2 Dec 2026 11:06:40 +0100
Message-ID: <20261202100714.115460-2-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020727_346423_6A275D65 
X-CRM114-Status: GOOD (  12.14  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Alexey Romanov <romanov.alexey2000@gmail.com>

GXL and newer SoC's uses the DMA engine (not blkmv) for crypto HW.
Crypto HW doesn't actually use the blkmv clk. At RTL level, crypto
engine is hard-wired to a clk81 (CLKID_CLK81). Drop clock-names
field from schema: name "blkmv" is invalid and "clk81" is confusing
and sounds like something global.

Also, GXL crypto IP isn't connected to the second interrupt line.
This binding is useless, there are no users of this line.
We must remove it from dt-bindings.

Fixes: 7f7d115dfb51 ("dt-bindings: crypto: Add DT bindings documentation for amlogic-crypto")
Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 .../devicetree/bindings/crypto/amlogic,gxl-crypto.yaml | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
index 948e11ebe4ee..fdc39797a2a9 100644
--- a/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
+++ b/Documentation/devicetree/bindings/crypto/amlogic,gxl-crypto.yaml
@@ -20,20 +20,15 @@ properties:
   interrupts:
     items:
       - description: Interrupt for flow 0
-      - description: Interrupt for flow 1
 
   clocks:
     maxItems: 1
 
-  clock-names:
-    const: blkmv
-
 required:
   - compatible
   - reg
   - interrupts
   - clocks
-  - clock-names
 
 additionalProperties: false
 
@@ -46,7 +41,6 @@ examples:
     crypto: crypto-engine@c883e000 {
         compatible = "amlogic,gxl-crypto";
         reg = <0xc883e000 0x36>;
-        interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>, <GIC_SPI 189 IRQ_TYPE_EDGE_RISING>;
-        clocks = <&clkc CLKID_BLKMV>;
-        clock-names = "blkmv";
+        interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>;
+        clocks = <&clkc CLKID_CLK81>;
     };
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
