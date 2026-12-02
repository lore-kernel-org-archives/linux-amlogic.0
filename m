Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A780460A2639
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TR6x2yfS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=mNA9SPYG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OUMV8ZUo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JKmdyeqCanh/7ea3IDvutZBtMT3UYfF4LAffggPOKVk=; b=TR6x2yfSa7hz8veFfMbjIphO1I
	TJMrMe3j25dZS2Kjf0228G1ktXSfUya94nroACP4LlkU83Q3D9BVtOTYZkdBw6VYKT9n/g5sjhzUs
	6V1QH2DM0vxHk+5eTCPPL8qoCU3i3/XL0BSCJA0sJvFeU8RY0Tp5tvAfCNbxmX6DsxHUUUHKC9k+k
	ooY5B7tQv54Vmd6khm/joDozYI0PkMZpjJFyHxbzsAJIiNzrn8By/aPnqtMP/cHOHPF70yDTsJWZh
	MeCfwjIRJcDwUpdGjI9rlXC0wQtxRfXCNa1ijpTmizVu/jZEotoj5ZjN9dRCm4IP6FyjkDsfT/iUW
	EcGYVEdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFW-0000000B0s2-0T1p;
	Wed, 02 Dec 2026 10:07:42 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFS-0000000B0kb-3sqe
	for linux-amlogic@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:07:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=8VDxRfMZCaPn7h3rXa4xolD5lLAcRsQTPWmIK3Fn1SE=; b=mNA9SPYGSXsaIjnCf5MjBDB53W
	ohaoLFihsfOODhdWRfoJGv/8whKZCEX8cI93PfJYXOefkj57rxTWxBB9FDhmwLNmM/02mJBrdvaLM
	IITdpFughgR+Ss701tuSM3HSJ7Bz3foyqXIpM7R9I9XnYxleueAbo//BK5MuHd1lTMPoxJT8PtkDq
	s86bjR/InSMDa0MKsA+rSEL/55t5tDtx3Sq0TltwC+HTeMTLWuX+54uU5H7HkIFZiQD9WsGhPlPTB
	hA6yhDmC5vA6LuW/t5skMUNM8Ii2vZ8dJ4DviJ8VBI903Q34j3wdPE+NQijx54ztbefCp1m6sq7Z0
	JSha1unw==;
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFO-0000000C88k-1nXx
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:07:36 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-48e09aa5264so7430739f8f.2
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206053; x=1796810853; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8VDxRfMZCaPn7h3rXa4xolD5lLAcRsQTPWmIK3Fn1SE=;
        b=OUMV8ZUoWvzsr/SWzn5XD+cTu7TTH5ItSI91dz/IPzq+w2+2aJtOIGvfXBCviGugHL
         PQLe4rVVFzTKTdW+42P6I0xb3bSvXk9gk9KOVpNcVbkAVvDrefLUoPpqTSW0jaiwrPEq
         z1fqH8Lo/oH8A+miB/z40PVBxAlwOI0F+SFN0Zem06iPRORCs5IS6AaEukKavu5hTZXV
         oQ7ONTsxV3IsIgEG29iVtuO7IOBf5E2iCJcOkdJhF0SzqOXCMCJIzssMIf330RYYVqqW
         ESenjzLzTuDqOfBeAO7tE1B1dPAn6GN2Jj+ZeTW+rVcnGkGyebOaaN4oXlu1eWES4F9F
         UQNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206053; x=1796810853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8VDxRfMZCaPn7h3rXa4xolD5lLAcRsQTPWmIK3Fn1SE=;
        b=yefTblSY4jYrCkOL1RZPoGbvCPiF1Tdxb1DdBkOlZz81DQCwELHPj9KREkooxkJUeR
         DygX3D6I944RGOqGZj8RpOBglvymeO9LBvYudKsXOsCnMiPAq8Z0m672mnP6iMs5WD9s
         KVSxJcw6v4FP8ZV4qllqOt/yIcbX+/2+txzGkB7/zVrdsb4RrS0PdKYl1rxlMHfbsFeA
         XzfM2RcGUo/dbmW9uGLU4YkDFZ16KOJ3y1/veYy1kpS/d8Ceg6Pbiou68VXJDABmeuoA
         4fogM2t0ZC2FO2ysxZpBwhJXpYYy74Y3Q3wKhowE+nXVJU0EXCC4CI/ipjLfdiKAbgYM
         wmxg==
X-Forwarded-Encrypted: i=1; AL+hErFrzMIEDHlUDtM3cKWTZT+HrdJ83Qt0DsvUVe5NPmamLiZfpUXjyRJcB3kh+djni9cXSz0/Xrwkqp0KaV0X@lists.infradead.org
X-Gm-Message-State: APuU4Z9EdEf8rLM8iNKopm8nqjVoqg3DTwYWO62T0/8+D3qq/npxeunO
	HIeVrQTEu0g0AOUxSU7gfXef3BF8Hze3qaZbGPZD1ER0uZAtqifPD8dn
X-Gm-Gg: AZFdTZe5hp4HcOgFgVoNgwPHyzIRRyHNfiYmZHlQcNn1V9qZrckCPods6PzHXvDMip5
	FBxvXrrXt2/vb+0dGzL7UzTdssPfjxhJCjb6CWMIBxeXUeJLI3poiPtJHe/bNzhe+Sc3gv6WduR
	wqxZf+13X22PukXQ0WBCNXyqQAVHRcWHo6ftnzbs9deGrnOgO3lK7J8C3VG5z7Ml92YKpHgu7Ft
	rbc/NJZZmp2hQU1eKYk0pp79+QMHVA3VkVCsvhLT9ShWzs22hX/ompnUzLCyGgz6nJjMsSh6Qih
	V6SIc6/z4OZbWNfcKqjP7kywXLzSHIjqFPeC2l1XUMXnZgJWhKy1089tJ58Mveg5423oVTslikF
	+F4bbyE/n6R19P+ruWToWd7BVnt80WXONZUloVb7H9R1bKzvEUHu+vihGI/uWH6FLlshbOWW/Sz
	sOs9ZGe6i+rgdYjcULKUMwdlRP9xFoRu4NHV9yORzIhjGVUBVfBTbavfxQRvVWnzjTh347B6xUX
	QhXVg+b2xoXjUk6R6Da6HWgaIgqeUqVZYuyNy2v3Au/9WnxlffdKRuLEK05yjpqZaCZ2Yy3GnnA
	0SrOhRJQbhd7x7slWWv2v5NgCCfv3msQFv4Zj1TqVihoug==
X-Received: by 2002:a05:6000:4812:b0:491:a219:8506 with SMTP id ffacd0b85a97d-4abb55183dbmr75612140f8f.48.1796206052514;
        Wed, 02 Dec 2026 02:07:32 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:30 -0800 (PST)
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
Subject: [PATCH v15 05/35] crypto: amlogic - Remove clock input
Date: Wed,  2 Dec 2026 11:06:44 +0100
Message-ID: <20261202100714.115460-6-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100734_642693_D44D55FF 
X-CRM114-Status: GOOD (  14.84  )
X-Spam-Score: -0.2 (/)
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

Amlogic crypto IP, which uses DMA crypto engine,
doesn't take a clock input.

Fixes: 48fe583fe541 ("crypto: amlogic - Add crypto accelerator for amlogic GXL")
Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 8 --------
 drivers/crypto/amlogic/amlogic-gxl.h      | 2 --
 2 files changed, 10 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 24ef7d5a5607..37224d75edfb 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -9,7 +9,6 @@
 
 #include <crypto/engine.h>
 #include <crypto/internal/skcipher.h>
-#include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/interrupt.h>
@@ -267,13 +266,6 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (IS_ERR(mc->base))
 		return PTR_ERR(mc->base);
 
-	mc->busclk = devm_clk_get_enabled(&pdev->dev, "blkmv");
-	if (IS_ERR(mc->busclk)) {
-		err = PTR_ERR(mc->busclk);
-		dev_err(&pdev->dev, "Cannot get/enable core clock err=%d\n", err);
-		return err;
-	}
-
 	err = meson_allocate_chanlist(mc);
 	if (err)
 		return err;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index e0bc5c39bf2c..5149dc6e9f60 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -91,7 +91,6 @@ struct meson_pdata {
 /*
  * struct meson_dev - main container for all this driver information
  * @base:	base address of amlogic-crypto
- * @busclk:	bus clock for amlogic-crypto
  * @dev:	the platform device
  * @chanlist:	array of all flow
  * @flow:	flow to use in next request
@@ -101,7 +100,6 @@ struct meson_pdata {
  */
 struct meson_dev {
 	void __iomem *base;
-	struct clk *busclk;
 	struct device *dev;
 	const struct meson_pdata *pdata;
 	struct meson_flow *chanlist;
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
