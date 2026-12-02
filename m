Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF8F606A6B7
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a1RYB7LE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk/GI7JE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qZzo8+DDanuY6OcdHoaRY1LfIftM+NF66zr1zeOLk28=; b=a1RYB7LEJUMsetRZj9dL3pM9Rm
	z3LqXECn3PE+S+YH7nk1wkhGXNTS78tKeK3pqvIR26RvrXfn0hNxZIKPvKS5jOKbAXnSIuSYhTCty
	bUsE0jdT30c9PelMv669Lt792bGQsgn9zxh9ZXUpzwJpZmCtIFH+F6Tp4T1etP2l0dKaA2XWtwnFo
	EL4h+0SXj4dXuotsME95wkCLtqpa8ktNeNcvNoraemyA63U4jUJgggmyZq7D6o6ajdfQBtzYp3AHO
	w0guKylpB6z7XRo9DOgMPws7JaowIJs2bn/gI85xSQ7wVeFi8XR3EvfCXTMX/vc2GdupxK6EwsjC/
	PMkrYqnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhId-0000000B4YE-384v;
	Wed, 02 Dec 2026 10:10:55 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIT-0000000B4Rj-127o
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:10:54 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so18738705e9.1
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206243; x=1796811043; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WetCINs9vQreDa0SPPdyDVDR5et5VeuCMNibCAFpLac=;
        b=Sk/GI7JEN7Jw3y17u4nAubficqLNhkxTl38xVIZjPnIpvLC/qpMfCutTk7d2+a0cAh
         mo+2AzSwTjMoFi70jY8giQ28JozwUHRZaR3HIhpyRbNlI2T1oJK8IWz0LPB+DvA6nvou
         j1RJJU3hKesjizQKKRUU3aS0wDA+I32/MYoJkXjP98+/L8Lr335ojeLYKFn23X25INjq
         xyxBeuImXzjPEzvuz9P8fUES8xAmUbvV8NaS5/H+Fm+vffVoJ8coxRJM1iZhhmQNW8Lo
         My2O8s8Ou6iijqLFArSWMvIG7oIdoc6pVV6nr5y/F3L3GIHPYOkqtFKgyAqNkO6+x5hF
         EfGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206243; x=1796811043;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WetCINs9vQreDa0SPPdyDVDR5et5VeuCMNibCAFpLac=;
        b=jPfuvP1eu2VV8zf87fNd6frKbofpepCd1rNL3ePtQR3nzAR1mGXqGdG0S66o+slJFp
         t4DTtYto8AaFmYKJdl5v32+aH6R7uKSep/kXI/1/Mw8Ud2Ag465FbTXCU1hW7cfP/Cb3
         7GHKno8CI0XFnB4JjRkWRmOBvRz7s/IeaFbnA2veIxaC+YGmYqNEQ+1h9uYGO1C8l3T9
         YxDH0OS+z3Q1hOuf1sEbX+VCk3+Lhy3e6hawlwd1s/h9WenR+VzPaDcCSlQsWTm81n60
         FBm7ULeacff3SjkIn0HjgYwmNMBQLMmggufDUlGGcu4lMFEsKzRGb/THPXvT35ghVV3e
         6bgw==
X-Forwarded-Encrypted: i=1; AL+hErF5Q6aDAM2j8YCVqGPoSa+Zek78sLwPzkrps/9JElm1oalVI46LEFcqpI4HyrcI0zvDHNeG9JtQ6JZV+dY6@lists.infradead.org
X-Gm-Message-State: APuU4Z80VmoeuDjFEMd0iThd04ek/JLr0tTPSh0QMemvNveXYGrq11P/
	0ETBlSB8zQzPu3JyH3iXF9bdERu9j6jL0SOuG+NuM0gbfwNcJqG95hHz
X-Gm-Gg: AZFdTZej3ln34WY2VHoLq6gNdbmr2NOGGSjOG9wb221aVO8gAhqFZ3uK+21+dOzfHqn
	qrSEye26YxFsWLHv/D1eIKApfoaiSI2QmsHc8Rcn+Wj9Idpbq5xucr4DE4svdr1JT41CDCbb0Lh
	Wq93FqrkULq3YqcVtgLHf2jpQLZHWPYCHyjtGX2TV4T0Acx3khrmC/Xko1+/a2A4ncZbENa1eh/
	R1jpWrRLNtF16/E/H88+oEGF4eGySv59ns1ZWRkRak7132f6ly8joWkCmRi9nXk6xb2JX9I2PG3
	XxKFAS5rjEgiNQy1yHIkKsmoQChZyzNee5E0bB3rVgIjBRZehv+nb6HISK5RLjNF82pAbZZ1L3D
	VrgnGZyRwAqIde82Y4XbGgPZ3SqLnhnxx5lf+AdzQbUaFrTNXgmEp4cnG3uRrZ7ob6R3PKfP2T0
	uxZLT2eL7FxY9gfbDK6kKtdLK4oEGbtoYeUjlkNNphhhr0KXjm+DqLb+7D7ePV9Yso2j6DbSq3H
	5M8ZKoXTCXDZtA08tTdRTL3nKJjdh54exSi32/7XuCXnJVq1UzoCBu6fo5Cs2fodzYbX0KYjXWp
	+B7fX5s2D98pDrgf4aDQ7VZyZyJMh2P89/+4qrk5eAaZiyGg3iuhHvbKt2qsP0CZ4jk=
X-Received: by 2002:a05:600c:5303:b0:4ba:4928:8aec with SMTP id 5b1f17b1804b1-4bb88807d7cmr726701655e9.9.1796206243116;
        Wed, 02 Dec 2026 02:10:43 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:41 -0800 (PST)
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
	Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: [PATCH v15 21/35] arm64: dts: amlogic: gxl: correct crypto node definition
Date: Wed,  2 Dec 2026 11:10:22 +0100
Message-ID: <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021050_259918_172743D3 
X-CRM114-Status: GOOD (  10.68  )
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
engine is hard weired to clk81 (CLKID_CLK81). And remove clock-names
field: according to the new dt-binding, it is no longer required.

Also, GXL crypto IP isn't to seconnd interrput line. So we must
remove it from dt-bindings.

Fixes: c4a0457eb858 ("ARM64: dts: amlogic: adds crypto hardware node")
Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index f257fe3860f7..5d0bffda8f19 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -68,10 +68,8 @@ acodec: audio-controller@c8832000 {
 		crypto: crypto@c883e000 {
 			compatible = "amlogic,gxl-crypto";
 			reg = <0x0 0xc883e000 0x0 0x36>;
-			interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>,
-				     <GIC_SPI 189 IRQ_TYPE_EDGE_RISING>;
-			clocks = <&clkc CLKID_BLKMV>;
-			clock-names = "blkmv";
+			interrupts = <GIC_SPI 188 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&clkc CLKID_CLK81>;
 			status = "okay";
 		};
 	};
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
