Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02C7606A32F
	for <linux-amlogic@archiver.kernel.org>; Sat, 19 Dec 2026 09:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o1M6YNsj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5ll2ivAi1yQTEpwWmYXzY+8q6WjC8vJLpt4lZ8hI9Z4=; b=o1M6YNsj679n3Yxbb7E0yA2B9K
	tbtkQhJgWuunV+JLIEittIDcKJD0tTszeW3o5y1cEoe6PUuNC7PFhYUQpY8RkfuyDUSJMXd8yqT5w
	Uy2GtjNiknUpVIGX6m7uWuN/etES6WYgf8RPq9dy2Qvf4J9aB3WMfNG/4ZPZ2xqFiMVTgiv/EyDDm
	557UGGT5Y0jkfhQo3JPXZEANWfvwmbORBUxsI9RcNwxHjOTVs/IgtRpdC8OIMthxZ2SyIHYlWU2lP
	M2E5DjZe4AbbxtjLELHlmimIzXV3KCYlfpbrWZB5dHXiB2ySFN807V4kv+EB2jqWc9m1uIOHEoz56
	mjdLDd+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqtn-00000004Xse-17AV;
	Sat, 19 Dec 2026 09:38:43 +0000
Received: from mail-wr1-f47.google.com ([209.85.221.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqtc-00000004Xlj-1lpV
	for linux-amlogic@lists.infradead.org;
	Sat, 19 Dec 2026 09:38:34 +0000
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so1796300f8f.2
        for <linux-amlogic@lists.infradead.org>; Sat, 19 Dec 2026 01:38:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673110; x=1798277910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AkKSyos9BpZvoQEs5FpFrE/CpK1+D9mYYxlBRKi5NC8=;
        b=J0BjbuyZw91PJedY51TMh/y0oyaYUqhzI6f7NUdc9ysfblSvQ3r/muCt7/NxZLk0CD
         je/LuyWbohyno3sthBAP0Ol8idgrgiNHXcAeHOZeTmN1lRMZJhjGeRpdeHEgGxrT3J3O
         Zu7BkrAMFaacVtVEu1v53iOqZ7dGP3Ofp3CG9zmf1bSfhcdyQh4RAOG19hPecx2YkpaH
         fnmaREv+qfVWtnIfUskZtDEeXd0YkPFkod4MloRAt/w9thTMxZxKhUYmOIt/rvkH9jIU
         nHi9NJvn8Dgieu1rom6thCwDO3CrWEj2a0s2dImsbrgZu3DOMC7ugHMZg3R9yLB3+ojJ
         x+Cw==
X-Forwarded-Encrypted: i=1; AL+hErG2hgUCPcyz4h7zfQlOrHOd7X5ar8HOoTmo7Bls4CDRex+wX7OIqcTSIandcBfZbBePdy+3gIcbZwCqpVXD@lists.infradead.org
X-Gm-Message-State: AB4q+uF+sgeXzdB8SJC1vya5mdt58RB1EjYCufbIiuXgFxJsfX+Mm8QC
	bjpge2c7UjVZDISdzBWz7T4PzTDMScS/+FVv9F9TG+TJPWlFVtDxXFcI
X-Gm-Gg: AZFdTZe6iIVDTKNzj4DsSggUbnfSfwYz2GMyYdWsyd4u7B/6jzuq95aPqcANhF55wC9
	9GASltwTToByS9/YACiL4zFWIqew4fAQZa+E0UKZlbWyFV0wDClH7jmtsXw+Ih5aMrwoj27TVYf
	ZrWH9Y1OzR+ZLl2meIyPWUVbsePax/Z/5WjJDv6ZVK8HKNdBzyeKdyFJxrMCh+lW8IHZKr5VHJW
	/rGoGSlFeKY9TJ0AZvGiEkOogKaLX8rqJT/dZea7h2z4i1nimVoocDbFILPViKSnBDnWx2O3ytl
	sa7AwwvdP/F3cWs95V4UBgBHk0tYW0j7hMu6HEzjjBHZUYvwiWbNmwxpS8LrHpNu2QY3xox6Neu
	D8/TXJqNzmPRZaExfSLz2H8piYZIhtSPScDv0xGPSu/32jYjsg5ZE8MLxLDf6QWj6n7zI8sW5Tv
	X2XjlAYWJfUDCTxQUVKlaBCpHoUKZynV6jXdVC2GjYyZuOkTXERdECQPdvKSMf5H0XnqM2qW4Ju
	TKCjRE6FfW+z0BcvSEByNlzKKaWVxswwh4b1zKQBIZsCLu3Wh22TF7zpV7oEBVhrcKCqdbKLo5W
	YzeVxKh9eiWaZkPFgWS0owX6rDv53GZcYFed2fyWSKOS6k9HcBx5Q/tq0JUab+ylcVc10UzdgOX
	BoOKpauN8sZUGKqD8VkQ9R5fS20vnu8ojZjdYeiqUZEWRNLg8aMJtOb23Xn3pIpH9RJw=
X-Received: by 2002:a5d:5f84:0:b0:4ef:21d8:f24b with SMTP id ffacd0b85a97d-4ef21d8f439mr1119197f8f.3.1797673110480;
        Sat, 19 Dec 2026 01:38:30 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm3079595f8f.26.2026.12.19.01.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:38:30 -0800 (PST)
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
Subject: [PATCH v2 2/3] soc: amlogic: clk-measure: enable the bus clock
Date: Sat, 19 Dec 2026 09:38:26 +0000
Message-ID: <20261219093827.1038690-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219093827.1038690-1-tanure@linux.com>
References: <20261219093827.1038690-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_013832_462696_8C18DBFC 
X-CRM114-Status: GOOD (  12.24  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the T7, nothing enables the clock measurer bus clock, so it is
turned off at the end of boot as an unused clock. After that, every
clock in debugfs reads 0 Hz. Enable the clock when the device tree
gives one.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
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
