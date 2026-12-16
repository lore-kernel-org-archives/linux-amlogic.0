Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A19606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 09:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A42MfIxA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ARgmXYmN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oogWd4WawZTEXXBZkko7CaM9ItYjTPVoua90y6ckfnU=; b=A42MfIxArrOlCnS6kaT0PebFb4
	DrsjEWqcx1LI1YUQQWwE99nWkmpA/vsS1cNtCTE/4jN7th8Q8pdldpTIcOi0rQihx11j/ESF2zbsc
	nxOOXenXA1oQ+cypmPRoK32NoSg+x+MCiRZD65GWPVqGWawch5QaUEKBnSg0doqAsGlIi5lpg08A/
	QAR/oaya9hXWMUTQtt+IJ7jrmj6io7NNt8E8fFRxsUNFlIefEPPJbOxnn9hCP21L372A3JR2Meoui
	nI5QIF2A2+j6ZZGXhMQF8c0wkqFcEUDW3GbNxJJ45EADo38A7t4K50F3uETo7lEbetanlDiAWzSAB
	CIP3BChw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdld6-0000000DC5R-3D0s;
	Wed, 16 Dec 2026 09:49:00 +0000
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdld4-0000000DC4L-1NAe
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 09:48:59 +0000
Received: by mail-pf1-x435.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so800691b3a.1
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 01:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414537; x=1798019337; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGGQLbqPD0LGCLgIM45Iy864FOvQJoPpfIskUDJq/IQ=;
        b=ARgmXYmN7gqRuCvwBGfBwoC/a18LH2wWna7n8+rmF1umgFfnHmWzuVUAhUO2+gpUZE
         1YtHn4PZnETImf1CkaNj4X8dpqw43E3L4c9/6o8IdAgmKwlnIZum7WPdOv6MiivaRSnR
         loCEPEs1+1JJO4ODJ8SRxGHAWIThqWg+BPnGhV4M7hhHIVq/ip511EYvnamRacstjELg
         LG2SFgVbE6NixLJY/lcFwv9QiPxrQjca3bqiO9TdN1EaRPZErPg7PSim3GvIV5ZDOnOK
         s3AQWgq74t6nhIUt3VHbkCExQuITCNNIXq0xsHcFbQNpVuXbR3SVHyUYfiT4gG0msr/9
         DDZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414537; x=1798019337;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGGQLbqPD0LGCLgIM45Iy864FOvQJoPpfIskUDJq/IQ=;
        b=R+SixEEqLmxIpdbtXWERGY73KZPtC42OGCyyaqLS/3thB/Hma0njkCWG1caZ80W6WU
         zl0PbSd/8eJkU6ET6EyTkUQjgYCkgI6GhAaiNQQzshrqJ1MXj2dpOnRyKziIc9m0Dko0
         tA+LVMEvCJKKtEU4XDGXvf4X05nCuF+lrFGqcV6HOJJVFtWW1Moy8tYIP3UPcCLsHw7+
         Kou1HvNXLz7f3B3zHXoA5evmQEbm8WCvpu2ZHmZru5AOxFkNsVLMiQTRY9UXEnL8e/R4
         ydhQjAN4OTbZ5iiMq4ct+0TJxe+cVhqMSHmh9EYaDj16njTg+LQtAiO+fmCLY2HeEXep
         d1Gg==
X-Forwarded-Encrypted: i=1; AL+hErGwxhUdGcQ8cl1ojsMBZtsOnBaqX0GoasJ3JsNGEMbDq10NXBx0sumixIGhJErYcvz9Mea1LVdugjXhydgy@lists.infradead.org
X-Gm-Message-State: AB4q+uGwsCDRIqKNv3Djwq7OOE5/JZ8q10Vs0wYFtQDLwU9KKTfjmLhF
	U/skl+h/l/KrcYkeUm7z58Q4cJldSH7uYoSGXn/U5pOPBgsqsnkD9qY8
X-Gm-Gg: AZFdTZfDUYv7oJbxFeQNYyk455vTcEv4rk+g8TsQltgfcTqVjwplA/c1zkSx/r71Rtc
	+fC3jy5gf1k+I8oPmxxXBuFGMfqO5pNibIJthO/Rpcv7NsCl4+/NYyRNpy+llZLZfLZqM7U1f89
	Svo5pBhYLSDmn3Y9OW4rsHfxkX5Sbl0A+macrFPy0i+RxuN5TOk/kzEtynJWsU8mFA88FaHM0uv
	OPEvBMXpAexQbqlxRMjOkCOWlHwf2uo1ECtRlbWRs2tdULympYS9klk7NdprrIy/WX5Qodsvc94
	GGGmLnfcLwFYUPO94H71pWlMJE7c9ZbOET/pfcfFFiRlgSu/E38/OP7evcGw0dzEE0SAAEgokgC
	LfL0Hzm+8Y7HAzW4UdpYa4f8x+JGUnq/GR5UuWtvNzqasb/v9BwkDADc12s+kPcnIpGqnlv2+DM
	xn6EVSLq9XSy1DBkZ9fbucwxG/eTe4MUp4h4qE/5ypAo1nO1VGO5T4WvdxD2rjg67dI2p+l8WDD
	RD6h0zFFudsJdXsZtO9QztC69/NJ+1Q8WBssueIQVI8BoyiwV6c4C0j5d2lRuVjPPEL/9qK1PSp
	O9ERmhB0CwuFeU9A1hZZAklJNUpkaf0oKAY+Bs8bpOUSLpnhDyKTPDO2NJj1zP4=
X-Received: by 2002:a17:90b:580b:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b94ca43d6bmr1359909a91.58.1797414537379;
        Wed, 16 Dec 2026 01:48:57 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38b2sm43059105ad.10.2026.12.16.01.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:48:56 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Xin Yin <yinxin_1989@aliyun.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3] mmc: meson-mx-sdhc: Move IRQ handling to threaded handler
Date: Wed, 16 Dec 2026 17:48:40 +0800
Message-ID: <20261216094840.149097-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_014858_376664_59327728 
X-CRM114-Status: GOOD (  15.43  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

meson_mx_sdhc_irq() is registered as the primary IRQ handler and reads
ICTL and ISTA through the regmap before waking the threaded handler.
On PREEMPT_RT a threaded IRQ handler runs in a kworker with sleeping
allowed, but the primary handler runs in hardirq context, where the
regmap access takes the regmap spinlock_t, which is a sleeping lock on
PREEMPT_RT and causes an invalid wait context.

The handler only checks status bits and wakes the IRQ thread, so it can
run entirely in the threaded handler.  Register the IRQ with a NULL
primary handler so all IRQ handling, including the regmap accesses,
runs in the threaded handler where sleeping is allowed.

Drop the raw-spinlock regmap configuration introduced earlier: with all
regmap accesses in the threaded handler the generic sleeping regmap
lock is safe, as requested by Martin Blumenstingl.

This was found by static analysis; no runtime trace is available and no
Meson SDHC hardware was available for runtime testing.  The
meson-mx-sdhc-mmc object was built with COMPILE_TEST=y and
CONFIG_PREEMPT_RT=y under W=1 without warnings, and checkpatch.pl
--strict is clean.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Merge the primary IRQ handler into the threaded handler and request
  the IRQ with a NULL primary handler (Sebastian Andrzej Siewior).

Changes in v3:
- Drop .use_raw_spinlock from the regmap config: with a NULL primary
  handler all regmap accesses run in the threaded handler, so the
  generic sleeping regmap lock is safe (Martin Blumenstingl).

Link: https://lore.kernel.org/all/20261210070207.367475-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com/

 drivers/mmc/host/meson-mx-sdhc-mmc.c | 31 ++++++++++------------------
 1 file changed, 11 insertions(+), 20 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..aef00aec1d16 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -534,11 +534,11 @@ static u32 meson_mx_sdhc_read_response(struct meson_mx_sdhc_host *host, u8 idx)
 	return val;
 }
 
-static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
+static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
 {
-	struct meson_mx_sdhc_host *host = data;
-	struct mmc_command *cmd = host->cmd;
-	u32 ictl, ista;
+	struct meson_mx_sdhc_host *host = irq_data;
+	struct mmc_command *cmd;
+	u32 ictl, ista, val;
 
 	regmap_read(host->regmap, MESON_SDHC_ICTL, &ictl);
 	regmap_read(host->regmap, MESON_SDHC_ISTA, &ista);
@@ -546,6 +546,10 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 	if (!(ictl & ista))
 		return IRQ_NONE;
 
+	cmd = host->cmd;
+	if (WARN_ON(!cmd))
+		return IRQ_HANDLED;
+
 	if (ista & MESON_SDHC_ISTA_RXFIFO_FULL ||
 	    ista & MESON_SDHC_ISTA_TXFIFO_EMPTY)
 		cmd->error = -EIO;
@@ -565,19 +569,6 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 		dev_dbg(mmc_dev(host->mmc), "CMD%d error, ISTA: 0x%08x\n",
 			cmd->opcode, ista);
 
-	return IRQ_WAKE_THREAD;
-}
-
-static irqreturn_t meson_mx_sdhc_irq_thread(int irq, void *irq_data)
-{
-	struct meson_mx_sdhc_host *host = irq_data;
-	struct mmc_command *cmd;
-	u32 val;
-
-	cmd = host->cmd;
-	if (WARN_ON(!cmd))
-		return IRQ_HANDLED;
-
 	if (cmd->data && !cmd->data->error) {
 		if (!host->platform->hardware_flush_all_cmds &&
 		    cmd->data->flags & MMC_DATA_READ) {
@@ -833,9 +824,9 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
 		goto err_disable_pclk;
 	}
 
-	ret = devm_request_threaded_irq(dev, irq, meson_mx_sdhc_irq,
-					meson_mx_sdhc_irq_thread, IRQF_ONESHOT,
-					NULL, host);
+	ret = devm_request_threaded_irq(dev, irq, NULL,
+					meson_mx_sdhc_irq_thread,
+					IRQF_ONESHOT, NULL, host);
 	if (ret)
 		goto err_disable_pclk;
 
-- 
2.43.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
