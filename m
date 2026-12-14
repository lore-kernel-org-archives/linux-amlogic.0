Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3B79606A329
	for <linux-amlogic@archiver.kernel.org>; Mon, 14 Dec 2026 15:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tZiUR4ol;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QId15AVW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ys3vcmQBZaWd8VAf4Kfu46pqRRjY9zj1oYzu/6p672M=; b=tZiUR4ol+AlGU0dtTItDWlmqO9
	48ceXL9aBBlk1xzY4ttvLnHNA1FuvWXV+Rn6q2oNGGvqg0ws1qoxi9XzjSqZbtrtPRhvybw3KMX86
	+GtwKO3FbMJBrCfRYvL6/1cwKcGiCiFVHIP1IyNfBtRmttsdUVyxsCRj9pHsBwWJ3qhtn1/ubUPMJ
	Oa9lkA66vSb2RHMudlq0mipb9fE1HmoZ24+BC/wkbovyDLnjNESNuNkim726HdczeswgEeHXciG+r
	VdrUvR28N1jdIkSdfozNSU3pGiD+xwVLv0W6B7TSWN6WuFMUn2wHQsQCA+kAZQo2l9wasrdO64Nuh
	aZcFXjwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd82G-000000084Fr-0tmK;
	Mon, 14 Dec 2026 15:32:20 +0000
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd82C-000000084CI-2wro
	for linux-amlogic@lists.infradead.org;
	Mon, 14 Dec 2026 15:32:18 +0000
Received: by mail-yw1-x1132.google.com with SMTP id 00721157ae682-8b4d86f5328so25246297b3.0
        for <linux-amlogic@lists.infradead.org>; Mon, 14 Dec 2026 07:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797262335; x=1797867135; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=soKKBGA5MFRglaRBhLwEcQtS4Zm75JxYe4GqU+EhvLs=;
        b=QId15AVWvHydlG0rJvZzd/dvB6l/Bz/sZQVosaZe7ZcLnnUkVbwcSzEEYleksbkfs7
         8IyZ4Gvy2D8/M5n0nzVtpUc4MCVORaS4YCiga1T4T5BeZccETRiMvoo0hTlFc3F/dMht
         FbjiEwRgtSTJVEaCPSjKusneS2bfLooippd7UndjM4UYvjEWyt2308w9E5axFKWgxLAt
         W3j1HcJJDdDi63g6Hl0pSOL/tSPD2Yd7HbVv0kr6y5yMy8MbqIJwJ1wUReh4SidbQalN
         2kOIV7c4kn+rTKmJU/S3vr7RVdfZ2CLBjeNj1XT2jhzZ2GfmsoSETne44wnplQglEl0X
         Me+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262335; x=1797867135;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=soKKBGA5MFRglaRBhLwEcQtS4Zm75JxYe4GqU+EhvLs=;
        b=sDhEHJRh05jWy5DybE5Nty4y9Tyc/He3FKovhb8wpGjTHMObq86h/zr3UBsLlhZ6l7
         yZTa98vdScauUBDqyNK1iPIcMJ/hfszORy21IEtdw2Ha0lyiMX3YixyJUfoKY4wUMAe+
         c+W9Jzkxse4sv4XL+YIXqqnEPbUMhBeFLCsScqraEJ7Z9vRTEnE/mFlY/Ssp7Kdktxmf
         I9qIiIR3b/XzANF/xfgp+B06c3/9rQaDi1D52MWyLdlCLe8aI/jAgnZxgPB1EsHpeedm
         YcD09Y3QRsnw5UfCSVZ8Qe1Tbva/BxjRBVTVs6aV7KIs19fiApZrvFK95kHWkfSw90J7
         9q8g==
X-Forwarded-Encrypted: i=1; AL+hErEY7127Oa6g48vNLXjjYIT+BqiO1Odq/knskh4X3I5JVwDfEVZziIoLmW3FlOlm+X5c4x1gfSKlPhH53p2F@lists.infradead.org
X-Gm-Message-State: AB4q+uFFwbTr9Q27VBgsCXpzbpp8nqS7zPc74DHfeboNgQrng4JfzQgs
	uDGeHWDMwgf0HwoYqjsPuOuwcxIC1TTK1SlBrE4Fff5mVlPyyt7pjIJjI94UGhEBjtY=
X-Gm-Gg: AZFdTZeuT23ubLzS/wML0WYbXD0QZw/btyiDf5fy6kdehYThLs+EncyEycwz2lqzT1g
	JR4vebKe9ghJgbTVNqkL3Q+eAVHDFP9AT8I8AuMISfBE50ZoFWpG8vkf4lPZwQKXYCQ0Tb1XtsK
	QEPNkwJ4ELNFr0cGtQOlkPjQOvrULS5093yQzIhnxpJUjEx3pwi4a3ln9YY/zxeMfcAv4QZz5Yd
	PaB3ok7lVm7Cavzi9c8keLJDDRDzd+Hd0wVccl4LubyrJjb2UInZLea8ZbhquHtMjZYIPslS1cX
	IN6fOiyI24L9zwqrDiloaSZpvAb/J7MxBCl/SyFf1BrJeQNXkSHkWUPynSfyamFcpErT9EeJc46
	GKF7PkFWsjXZ1KH9onJ0e/pkrWwBuHiIwFwZEKA//7/Zi+bKq66N5Qo7PTw42uCMiYe5eze6Kcu
	S5PsCLAwM8VPtNXdBK7BQBln3+cHRLpBhfiMzmWfdIhFEqdYtIU+/bnDQY/mItnKm8wcGWHMhUl
	FWS/p/1AGrQLtNKD5QmiSoFacFaxppFQD8um1Rpfgq/UrT7iBo94J2t1KFT3iLnO1M3z5fQ6tPu
	6opcRo1VKpkGk6XRZxbwZP+BiGI+EOfS
X-Received: by 2002:a05:690c:e3c2:b0:8b4:cd96:e2e1 with SMTP id 00721157ae682-8b7724be622mr35224727b3.3.1797262335529;
        Mon, 14 Dec 2026 07:32:15 -0800 (PST)
Received: from [10.0.0.41] ([2001:1308:2636:dc00:b270:c094:9396:69b2])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b848b3dsm26515837b3.35.2026.12.14.07.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:32:15 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 14 Dec 2026 11:32:10 -0400
Subject: [PATCH v2 1/2] arm64: dts: amlogic: meson-sm1: Fix the NPU
 interrupt
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-vim3l-npu-dts-v2-1-5d6f92845a08@baylibre.com>
References: <20261214-vim3l-npu-dts-v2-0-5d6f92845a08@baylibre.com>
In-Reply-To: <20261214-vim3l-npu-dts-v2-0-5d6f92845a08@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_073216_775518_885867F1 
X-CRM114-Status: UNSURE (   8.69  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SM1 the NPU interrupt is SPI 186, as confirmed in the Khadas VIM3L
vendor device tree (mesonsm1.dtsi in khadas-vims-5.15.y).

Override the interrupts property accordingly. This fixes interrupts on
the SM1 NPU and allows NPU jobs to run to completion on Khadas VIM3L.

Fixes: 18b542e544d3 ("arm64: dts: Add DT node for the VIPNano-QI on the A311D")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/meson-sm1.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi b/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
index 8f5b850b1774..dae336d5f820 100644
--- a/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
@@ -587,5 +587,6 @@ &usb {
 };
 
 &npu {
+	interrupts = <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>;
 	power-domains = <&pwrc PWRC_SM1_NNA_ID>;
 };

-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
