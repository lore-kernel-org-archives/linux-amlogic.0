Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797CB606A32C
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U9tFo2qY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ARrapMbT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lF+xakCU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=slHxFtvlBVoJ4B6ZJX/lyhq/b5SD2aCPWOWOKduHxn0=; b=U9tFo2qYR0WZAiwfMzRxBDmMX/
	qAiMcJfkdlCUiHazm07dWs7hxm+cCx6whcvlPEKNYniByvwqd0lG/eGbPi2OQamNCC+C+gpy+VRwK
	wp37HbbSFwk3KzSHOOcUaeJ92B5M77tXpeFIZQsLeZ/K3Z2ZxmT8eMfJ2ZshOoK2Gh8bZxqdCWCxA
	6JhrqjfZXwnboW2hxsS7GUZ7NpMnVW1eAAKEgTj03/jYhKl2ZhFMlAezI7VZJSJoQ7YxTANZeGWya
	YbUVJ95D7FaN9Zo1E+I/IlgKPKgBlEyVGNDnKHXngLptV8AXnZVYaA2ooR8xsW5cOR1RnTeQNU4Ac
	jjFd1k0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhJ5-0000000B5Qm-090a;
	Wed, 02 Dec 2026 10:11:23 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIx-0000000B59H-3lY5
	for linux-amlogic@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:11:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=KvNEfCJ5vmed7JblC6CzGlYveYQBbcRCKMVX1I/zrtM=; b=ARrapMbTyJvQDToQZ8KIWRGFFm
	58HG0yU1G0gZlBGuNWLRFUkrkNImQocrz0V8KLfhyU12q6tVEDgPJeVrDNEOuWoHHOW0zUtxpqiIy
	e7cscNnt9+IgLalS/9kpua002Ty7lLRM4xAAXYwGg4mSvIA6KLEgV69kCJ9IG0kpEgkhlv/bdePAG
	3PmgpXzT2OkUhTOqr7Py6ZiNZRkg8TyeMYwB6/Z8BDAAHHkdSrlZIszMpgLS+nYT54BvJmi8QFvck
	QMsSU5d4aO9XJnmq6UCHS+q0r9ELu94Dcpgyivy8wqLGx0Sv98/wBC5ecYjPhI7aBqpVNKFHMsPFn
	NkVS/TsQ==;
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIt-0000000C8jJ-3cYF
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:11:14 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-49d05d51553so87776325e9.2
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206270; x=1796811070; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvNEfCJ5vmed7JblC6CzGlYveYQBbcRCKMVX1I/zrtM=;
        b=lF+xakCUieBkHlxTQrbClzUdrx8mJ9FfCi82mgcZ7LoqPxF5FAqbx5eOJNQyUa+Kd9
         NcxHywxb8SGAAiUdG0JV5hiUcGWHXs2I6ZYHjDkAT54bceLY5gC1U0A178LzNWobS6tY
         ViwURNrb+DTD98cmNWuo0q9ioe9LWnL3oC7pKTprXyeYnQdOC4JywvV5fEF9B6am3/lo
         mI7qib+5UBqwjPw0YCdD7JHD261pfdp16f4TQ4tTJjwjAGI6Co46NhcLbGsjhPjFqdYy
         1RkNvi97Jf2mvpgJNVg+z5zHXg+r3ijGGNsO4EChEyL+3WjmKAj/SalD/Cpj5tCLwnjj
         nzkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206270; x=1796811070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KvNEfCJ5vmed7JblC6CzGlYveYQBbcRCKMVX1I/zrtM=;
        b=QCrC+P0qWiPUV3EL6GSP5hB3PgBTLnjzjq2rvb4hSSJpe1Bcl3+5NuPVDYD+AMSevk
         juzZjI8d5IZrbaG1jFSBAjrdGj8grJUb3uou9GPnTpJG6/sZ+K1541ZrncFXkcki/T0F
         QBkXewTgBfmzenGyE0L9m5zANeh0CHVgkrLobp0HcXDxx01+dRZ//p1vIa3VA66emFL7
         y+QzqAaOSSiYwcp+mhsnRlBLmdBH0hW+O/RZ7w6JJkiH+3iuhHZt8kQedN0LTZDYP1dm
         DzF+co4HpH1FlbPfx3GpPulPqGk/BQeNZCsrFiP6dzjPvLIxCYwWq/vdPksRrk5Q/vZT
         IKOg==
X-Forwarded-Encrypted: i=1; AL+hErGRuBlF7Pbb6tm7Rrza5kRCGFCo46xHZYan0XHkLYBwCkBKz0FxdrPM/TKNqWKXcL3JOg4iSKbJVb3JLi98@lists.infradead.org
X-Gm-Message-State: APuU4Z+nzjCiFlc/oCCPrAk1rXKEhjPlOtBKL3Fsex7mmNQ54i6PJTPZ
	GuK/RMFECln4M9ii8do1jqoyAr2iiBDUK4CGIOx8JYUWet4tUVjNZsmA
X-Gm-Gg: AZFdTZc/1QVyhhRIpfsX9D3bX6FTV4p9Wc2UIFduc3Qs8dVuk8xldyShIy9p1+ylcJ8
	XSdW1uQDie+041lVE/tYy605vWgSuSj+KgLZMSOmgF+yG0DrGxRIORZVGsGHrYcrYfekaKJMQpv
	Jhq1tQ1XsBem0xH3k3kEwYkyASUmnzhZVPaQkwE49/uyMQI8kTm2dTGjzq6PUaXFSTS/0VC4a3q
	RaK5XrH53T6iZkg0PE9o6koDwGHUtnwQxQWcVXPL16UZQ8iM8oS6FJgeah2BFJz7ieviEvYgE8w
	+mg1IRzOWSwWf0YGgWqirFSUOe4V3m/BWo6p02M1HH/U5X8fvUDzq35UoivcNa2C+U0+TzNUgqB
	zmSuKREDvo8RiIUQlGhnVscudbp9L7yQ6+OaeMBKN13QDweW7RTt1VpDSm0PJcZnYAJhnmngpoD
	ifmJD//A9ceaS0V78EC6rRAMFTugDorXTzgUkpFREKJrCqmSbbuWnS5oY5gAlSRt0cwFD9R1j+a
	r6VxHPKQwf+KHNAwnaIrQ5CdZCPU2mis5WeRsseazSd4OBBf7EjSPYPTadbgdD8ABBrZ9UWvQWJ
	hRTLdSJUMV01Q7Doc5hkkkVB5aARAnWIuuDEDMhwwFwEIFhJCFTjWgjMmJtzzWeEQ+Y=
X-Received: by 2002:a05:600c:3b9e:b0:4a1:cf60:dcc3 with SMTP id 5b1f17b1804b1-4bb88820687mr901268145e9.29.1796206269841;
        Wed, 02 Dec 2026 02:11:09 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:08 -0800 (PST)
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
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 35/35] crypto: amlogic: keep the bus clock enabled
Date: Wed,  2 Dec 2026 11:10:36 +0100
Message-ID: <20261202101036.116145-15-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_101112_155029_A009B60C 
X-CRM114-Status: GOOD (  17.88  )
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

The crypto node lists a clock (clk81 on GXL/G12A/AXG, the system clock on
A1/S4) and the binding requires it, but the driver stopped claiming and
enabling it.  Relying on the bootloader or on the clock being marked
critical is fragile, so get and enable the clock from the device tree
again.

The clock has a single entry and no clock-names, so devm_clk_get_enabled()
is called with a NULL connection id.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 8 ++++++++
 drivers/crypto/amlogic/amlogic-gxl.h      | 4 ++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 18c1edad9475..02d831ae2e1b 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -9,6 +9,7 @@
 
 #include <crypto/engine.h>
 #include <crypto/internal/skcipher.h>
+#include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/interrupt.h>
@@ -236,6 +237,13 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (IS_ERR(mc->base))
 		return PTR_ERR(mc->base);
 
+	mc->busclk = devm_clk_get_enabled(&pdev->dev, NULL);
+	if (IS_ERR(mc->busclk)) {
+		err = PTR_ERR(mc->busclk);
+		dev_err(&pdev->dev, "Cannot get/enable core clock err=%d\n", err);
+		return err;
+	}
+
 	err = meson_allocate_chanlist(mc);
 	if (err)
 		return err;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 2a298763b99b..122578fd0ab0 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -12,6 +12,8 @@
 #include <linux/crypto.h>
 #include <linux/scatterlist.h>
 
+struct clk;
+
 #define MESON_DECRYPT 0
 #define MESON_ENCRYPT 1
 
@@ -105,6 +107,7 @@ struct meson_pdata {
 /*
  * struct meson_dev - main container for all this driver information
  * @base:	base address of amlogic-crypto
+ * @busclk:	bus clock for amlogic-crypto
  * @dev:	the platform device
  * @chanlist:	array of all flow
  * @flow:	flow to use in next request
@@ -113,6 +116,7 @@ struct meson_pdata {
  */
 struct meson_dev {
 	void __iomem *base;
+	struct clk *busclk;
 	struct device *dev;
 	const struct meson_pdata *pdata;
 	struct meson_flow *chanlist;
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
