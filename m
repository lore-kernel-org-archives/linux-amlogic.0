Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D069C606A320
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 16:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uoGVmYfb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UZNP2hXHt/7YlPrE91KN2mKtdXUbNunPN4fyED06wLQ=; b=uoGVmYfbsaED6DIzTZyj4wlLt+
	zcyuD234h4+J2yuAqn54G/fIdcxukNvxd+V8tg+gsa0jwqANtRHtPEbdeRyX1xuzUFSIgd9Lj5AC9
	C7KlMDRwhu8j+mf4SBwcwdyI4OqsQYrwXSBsHaf7gifGVDafYCk66Fb56d/vE+Rvtk4zWnRtPZq65
	g2js/wXnDb3A7n4/S5DC+8MQZ4sqYavYN3ra03HFFH+P5GnQZpILu/67f2dg0AKeagdcIa9eX4m9F
	GEx6x9/HPMsgvdJnOGuVYry6kIHaeoIWRGP/sAaB4FuT8bisxSBF+5f43W8D/v1voR/cAp7C1YBL7
	nWcjHu3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrcv-0000000EKFL-2KhA;
	Wed, 16 Dec 2026 16:13:13 +0000
Received: from mail-wm1-f49.google.com ([209.85.128.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrcn-0000000EKAe-2eTG
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 16:13:07 +0000
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so15566505e9.3
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 08:13:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437584; x=1798042384;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=calJTzrri0pUYM8/syHBvgCc2f88VpiOzmBybcNRxKs=;
        b=Eshtr6GRY12kNk/HUWOSa7Zl3eZ9/W9hzeKAZEoXt0DtsYvll5eIqQlZr1vJmP98Qr
         sJJDaGUBgvbOa0r6sycScNoiFzKfYMIX13AILS2hGFVzOIc3n3SsS1Mqyo1I3sxLfnbK
         fRWdaD+nHTl+scjPb6XmvKvytTcp7fljSYBDXFb3PPyVsj30V4mYZxYbfaoPYnoY6cKE
         5cUkY9y3T3oU4AK1CSDdK4A5qtz+pUcx/QI9qmFomUolnlWzmaR3DcgmPn+Oi2DM0inG
         zrc+OVGPlM9UBQbGOWx+edotX1WcS1fGcHU/MgdPHH4bYuK9zJu9hbtiE6CNpZp2jmOn
         +GcA==
X-Forwarded-Encrypted: i=1; AL+hErGO+OYjdJp8GyRDzdihep30M7RSPCKdTuTrdY9ojzg0oD7QHTjiQwKirJMWcgFPkms8YQtsp+HnlabDnuG1@lists.infradead.org
X-Gm-Message-State: AB4q+uHaRrJY0AINQYXtutNIQg8wAnRCjCgDySRJlEcc+YIE3jq6Fuoo
	hH5vUimO5TvjsCZWyGpvJzv+WtjiP1K+GdOQ7T65qno1Qh3SPEnNFJv5
X-Gm-Gg: AZFdTZeVam5sURcATF0Ox+3SbCgjSF7Iu/9QQ1yZ/1CE9O16j2EiwyhLBIqvrmMZJBA
	Moxf66MAn0Pie3RFzSdfRZzAQG2doUOJoGobOW4vsHI7GLjdIOgf/uBm7basCW228vWORmjJeNT
	cLiGXgu2lTWiQiXSPyMmHUmrWHi472V3gBQ4FFl0qUxrFDrhZmtyyV12PPx3sBJ6A7suBm+reqW
	A2fVyArSgafY9PhqdcU5Xqxl6YTDoWDEAFECSOo4W9ZJ3eOkUdAjr2Aa2blhXc/MULxG0Ng+voC
	qTP+IPoGhudE/JYmSEz/Vp45pZkw6Zqi9rGf7yvK7pInu4KcC1tRBGKbmllcbuEiLKVVVea7bAk
	/MdwlsrrDbaUJvLRVpIJFwWVdm0dO+pd2nblJ8fH38Fulow27UOrsuz6v0KgAVBOwKD2R1QtvQh
	tgQrW95k4UlQeAOGS/UMIYXEybnNq9gmz7hq5yWlra4N3iHjjULMvoekFuHK1uRFnZWY2tWrhGL
	WoM+00RqChu5fSj3J7nUOdyYMHsvUYw1oQptrI53AhGBPtWbHhQkV6hMKaOVjrlTHZtOm8qFt77
	3/BofG2yyAPbtgWuLv9x+U8iLeueID67Jq2xYIcJhCVgCyySl0zloOuPWL5fK5rAgV4sHK3yc68
	9e635KEjMHAoPWXe2+g29pB0Hhj4QHlkzwTyvtPA4+5ZcwdnATrGEK6hZhStts5cC+uI=
X-Received: by 2002:a05:600c:4e50:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bd936b1cf3mr54540845e9.22.1797437583673;
        Wed, 16 Dec 2026 08:13:03 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm146677675e9.0.2026.12.16.08.13.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:13:02 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 2/3] soc: amlogic: clk-measure: enable the bus clock
Date: Wed, 16 Dec 2026 16:12:57 +0000
Message-ID: <20261216161258.1715473-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161258.1715473-1-tanure@linux.com>
References: <20261216161258.1715473-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_081306_185823_44D38D1B 
X-CRM114-Status: GOOD (  11.86  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the T7, nothing enables the clock measurer bus clock, so it is
turned off at the end of boot as an unused clock. After that, every
clock in debugfs reads 0 Hz. Enable the clock when the device tree
gives one.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/soc/amlogic/meson-clk-measure.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soc/amlogic/meson-clk-measure.c b/drivers/soc/amlogic/meson-clk-measure.c
index 645da75f3675..78d73006564b 100644
--- a/drivers/soc/amlogic/meson-clk-measure.c
+++ b/drivers/soc/amlogic/meson-clk-measure.c
@@ -7,6 +7,7 @@
 #include <linux/of_address.h>
 #include <linux/platform_device.h>
 #include <linux/bitfield.h>
+#include <linux/clk.h>
 #include <linux/err.h>
 #include <linux/seq_file.h>
 #include <linux/debugfs.h>
@@ -2000,6 +2001,7 @@ static int meson_msr_probe(struct platform_device *pdev)
 	struct dentry *root, *clks;
 	struct resource *res;
 	void __iomem *base;
+	struct clk *clk;
 	int i;
 
 	priv = devm_kzalloc_obj(&pdev->dev, struct meson_msr);
@@ -2026,6 +2028,11 @@ static int meson_msr_probe(struct platform_device *pdev)
 	if (IS_ERR(base))
 		return PTR_ERR(base);
 
+	clk = devm_clk_get_optional_enabled(&pdev->dev, NULL);
+	if (IS_ERR(clk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(clk),
+				     "failed to get clock\n");
+
 	meson_clk_msr_regmap_config.max_register = resource_size(res) - 4;
 	priv->regmap = devm_regmap_init_mmio(&pdev->dev, base,
 					     &meson_clk_msr_regmap_config);
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
