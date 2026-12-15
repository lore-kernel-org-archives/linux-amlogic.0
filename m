Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5998B606A321
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 23:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fN00w4ZF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k5H+AODBxzbePnj7vK2SFAmivmlRsGiGo18P3CXYlDQ=; b=fN00w4ZFKoZkVumdZX1jNxUVdl
	V+OTB59RmEqEpfp44cOCy9sHnJPy6cyqUoBsm4KLs0rjNbIpDqwzisdyz2RAzsruyLIf/5tPomjwd
	XMPa+S1nFc1u9EFuzLb1FRtxywTFo/gQMmFGJPoHuaZBbqP6LS9JEFFRnL8SDdefwGqr9p+Yhk5zm
	PTyPOU0KckgMv0btkJFRhvebOVyqeh6+rsrxmdfhVSXyEVkMlHQtITLj00Ok52g0kNcBoLtkr12Vg
	8n9vT7y4rS/9TLEBAcihKLqMU2dQKt34RQxidWP8h4MjTv9kchTIqnVYONegIVrMXPWgBZ39lPbSw
	ol1ON0tQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVw-0000000BnEl-41Hd;
	Tue, 15 Dec 2026 23:00:56 +0000
Received: from mail-wm1-f46.google.com ([209.85.128.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVn-0000000BmzL-18oB
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:49 +0000
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso12022825e9.2
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 15:00:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375645; x=1797980445;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lOubShrO8WbFVpO27vIYKUop98mK90amIvf6w4iXhg=;
        b=TOq3S2e1Fexm/f80aVXwzsmiibEDkB++IpRwIVsUSSe4W2R5AOM5OzhJYCOcOcS3eM
         RVgAiouplxW3nNsyoOVcfh6J0r5NgxZba0AjbWO/K4J6lTGw8ZqL5zEwgRrfB/MPjNDW
         eK3+jCy4xpP4hMVSirOFYDhoZ9Yn+leyUt+KlKmHZ5kN/5QoQwccHpL7t4pGKQUXq9/t
         6N1c7pWov2akCxYEMAELRmZjGbwC2iCZSDYZ6rdjROoUREkhOuS3GIz/HEEjDc0zIdpt
         G3JoJeCm11BEXJ6CNB+3HKrpNOzmN4V8w7VTUs/E8ENkuG4D/IRQ1bbMD0dgGjBArVa8
         XrPg==
X-Forwarded-Encrypted: i=1; AL+hErE94hpjk1Pk3WINIAuRX+nZQWFKfv6reocei2Bb4JU5FjO0fiMjvTjKKWjhPxr5OaGpGP3nR8HfgQ0cdtMk@lists.infradead.org
X-Gm-Message-State: AB4q+uHEZgaUsixDz//EKr4RseBMSfXb0WvUc1oQzPRNpaeAa9jyuoHD
	MX8/mvyl9SWNtzenmVv+Q1/p5FTYKcUpH720g/JCVANSbuoObtrGLHsQ
X-Gm-Gg: AZFdTZdcd/z3pWyquijhmBjTzcm+KPZMJ9CNZiTa74xNxm0JnxOy+xllryz59XmCJYx
	QkbGDSOgFkf1ozoxBkYUTIbfJBdKkh6cS9jf2ZzolIx62JzFKeeAKoAMue1ti7VAD3KWAqwsYGt
	FRBnSsDmB9SpYAdMD15Ya9LjvzopfGVUjOFKFYSA66yC1P4qJNIB7/fpT2M1chkzYwGHLHrnfpr
	lIJO4r7HZ8gpVX6ujttG+EYv3ap0WXb07mk/TbHgRkoxQz2PC90bEOgYmWcSWNRCMgOxi1NFw/U
	ZLi/t89uDoorLsAWjpFfG7lw2FU7vflF8g7/zLlKEgmc9UsJ4UulDCjzSk5j/Kmm3m2GeyZ5Oqq
	Dw3x4hthAcOKUuf8IRGs4QpEccz4d574JP+I4RsqUoo9p/tTzvfu0r83BJ4FxMS8eXqhKlF2RVX
	ZZCjXQt1emxmVEROQsvp4u7wmb0p0EVlxMFEedAHP27qV6zenmVVD+9Xxbq/a4mMwn7DAqNJIYh
	iGYjPR6DrAeEKFwT3q9u3jj0aKDJzt8xVngp2QpdNDUDQaILX3NEdIdF+Bkz4rMdrdYG5wt38xF
	7PcqgUwst+1IpqnuKI+gEvCfytTWwutydttKFEva6rs9nXP/y5SkSpIsYQ/c7Vk4uvfr0dxf46O
	HG8ZbHULtd7b2ay/cj3BwiOv1
X-Received: by 2002:a05:600c:c0c6:b0:4a3:59c9:a756 with SMTP id 5b1f17b1804b1-4bd92d06f8fmr11036925e9.6.1797375645361;
        Tue, 15 Dec 2026 15:00:45 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:44 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 3/7] phy: amlogic: phy-meson-axg-pcie: add T7 support
Date: Tue, 15 Dec 2026 23:00:33 +0000
Message-ID: <20261215230037.460215-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150047_358107_859400D9 
X-CRM114-Status: GOOD (  12.26  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver always asks for an analog PHY, which T7 does not have, so it
cannot probe on T7. Treat the analog PHY as optional and match the T7
compatible.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/phy/amlogic/phy-meson-axg-pcie.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/amlogic/phy-meson-axg-pcie.c b/drivers/phy/amlogic/phy-meson-axg-pcie.c
index 63d2ffe2fee7..f880d7bd796f 100644
--- a/drivers/phy/amlogic/phy-meson-axg-pcie.c
+++ b/drivers/phy/amlogic/phy-meson-axg-pcie.c
@@ -148,7 +148,7 @@ static int phy_axg_pcie_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->reset))
 		return PTR_ERR(priv->reset);
 
-	priv->analog = devm_phy_get(dev, "analog");
+	priv->analog = devm_phy_optional_get(dev, "analog");
 	if (IS_ERR(priv->analog))
 		return PTR_ERR(priv->analog);
 
@@ -168,6 +168,9 @@ static const struct of_device_id phy_axg_pcie_of_match[] = {
 	{
 		.compatible = "amlogic,axg-pcie-phy",
 	},
+	{
+		.compatible = "amlogic,t7-pcie-phy",
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(of, phy_axg_pcie_of_match);
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
