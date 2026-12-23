Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29783606A33D
	for <linux-amlogic@archiver.kernel.org>; Wed, 23 Dec 2026 03:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SmvZncWj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZQ23a55
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ceagglOS6wjEVTL7A5j7sByjQHZyKhyWEA8gIaL04IA=; b=SmvZncWj3UGtc98ipXI3EyGg4C
	t7R9foCiTrw8aceWz7GLNkErRnHKgF+bVb2AxMHauD4S7q0VWirrmXo946mXKyc7XZRogUrkIW8J+
	r7AiyhdlUkkjaLqvm+Yr8ArV4NknceoCufnWJlJUCWnnAu9urG9oW00vs9/8hQxTnOANM0ebztDj3
	FlF866PHx+6TjkVm53CMXAB8tm3ExlDpzyOmUF+y/mRr4aGGbRKn530aasVDQAd4qDHrkI9hMudrf
	KMv4vdGR+DfhCRiKBBtNeJ/Qa0nPkU/XYuZ93B5rJJ8jgeFl/tgbTR1fhF+gC16Ca83sb4kPKIqrH
	cDAmyOgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCx6-0000000C3s3-3Am9;
	Wed, 23 Dec 2026 03:23:44 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCx3-0000000C3pB-0MfD
	for linux-amlogic@lists.infradead.org;
	Wed, 23 Dec 2026 03:23:42 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso780487f8f.3
        for <linux-amlogic@lists.infradead.org>; Tue, 22 Dec 2026 19:23:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996219; x=1798601019; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yCjvGjCh6seYEN0K3ftXlZ0g9avYJaZcqneTijwW2+4=;
        b=xZQ23a55pfLqz7WuFWbQSqNu7OmXGSvUKiX5gyS0oSEovvyWwblDU46Kdu7uicWCgu
         q7rBrZLsHYrIzEKHXrIvi4EfBqcSEwQqwqUqlweypaZr1queIXdsOq5nTwaqgjHAOsUO
         8umaR9gFpV+oke+wE0XA7azorBKsUjvD4IQH2YkMYHx42PWRgIY+9kuJmw6v5fon/D6F
         tOrznLqQ9HOEIUP83d3VStL24UA8qLXW5m7kuDm0ydOBFvJwNtow1Mct7Z03DN1PnwqC
         K4sbMNXJSVqTSIPV+fSPAx1CHL8Hl/p9DwyulkbHvsdGSwVnylB090CyCamNN7udnabI
         R/+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996219; x=1798601019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yCjvGjCh6seYEN0K3ftXlZ0g9avYJaZcqneTijwW2+4=;
        b=zRM4zvuGqU2xBKjq2iIIkZk3C3GrtxV9LOOo4g2lin1gvicMOTcRgtfXu9jLZQnvpU
         6Nr1/KcyNt4k6KZGwaBmRIvV3mXcSRtuaZZ8mcCN1bt7cj1QsLveY8F/8pqPvB5b/VLG
         dsvVJ5Pc18gZDsjVgfVEBeEEdSbtS36XZwG+G0GR+CNJzSmnJZHzwhTQANTl3LzWbKSd
         7ftnSO+Aug81VoNNJ+sB6AvWA9jGFIY3ApuiraWwFl60/1Izrzj+lj3J1rj2A9gHz/vs
         9UKQnIlnwm/kOS9iEGyOQrQdkbcxHNqvmvfO/fMyMYNuaeq2xfMHR4WjFOOThgMvjZ+h
         RTQg==
X-Forwarded-Encrypted: i=1; AL+hErG6QGXERwQnpUVVn9mCjRGfsrErsBmqoZitCSDvWmrDfRcnjNqwLPAod23iIEnsqi+qWXS2GJxhc2DSturs@lists.infradead.org
X-Gm-Message-State: AB4q+uF89ROtjL0z05OhGAH2lOKTlb8ky+RWpmfIm5GDdV8/MdkiaQEw
	ouYMdBddOKhJM08bX4rpz36yL2496eXRBD67IWW9xohY4HxeqvrVFaRT
X-Gm-Gg: AZFdTZfsFaUoJsySsxxSMFejxEJprBAX1vkNb/MqM8wiEeeTscPZ39g0sgOFVPGmKZK
	p4Ywv5koQ/nacHzvGz7VYFMeqTC6B2et92h9XSkXapvNGJcMyrcNQMcW2XY4Iw3CC2KdwSpKtwY
	Uq07aWoJgu/0SrL9byq2w2sQIecMIqx7MuCZPoiI9ffLl8ERnxOrHV5kqIMiLy2P5+k3pBEm0wD
	fGi1Dy9vzmkGKh0OVQyP/BFgVH64caoBM/wS1iT3vsI7x7sRlS1NPAAHA3yedRlHSKQ2GRHQ8Br
	VF7wusoEZ/B/uRP+XOUb0nnvG0zBQyopbIglHSffn12NqVl96PTMJqkw0vU45ucvgwKmSteU0pS
	G7YFqC7438b7L9SrWLBk5LmfSoNZEzftpGktArycu9RgNl6J6JTYRfKHYQ7ixnkK974HOd/7qCb
	wl1gdSRU+xTI3uF9Yl7ScIqhrTqhO0pjbRjWaFIG+LKKKGJSJYgDXIv0PNKu+OdaNsoX/LxR5bC
	aQqZcVbofQjQVq7Vax72CvI6aPhGUBxoHoBao6SyL8yCVbBC8j+PS9ySjAHIFWc/64QllCuzMbV
	RkPNJi7x6QxTQVB5u0j5PrFUkGBvJD2sFSKG9qtr066jsasa/wlGJbZi8Hf8
X-Received: by 2002:a05:6000:1887:b0:4eb:d1b:e52a with SMTP id ffacd0b85a97d-4effb7972admr7617501f8f.6.1797996219172;
        Tue, 22 Dec 2026 19:23:39 -0800 (PST)
Received: from shan-YTG-XXX.. ([191.40.27.22])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm1330037f8f.11.2026.12.22.19.23.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:23:38 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: ulfh@kernel.org
Cc: neil.armstrong@linaro.org,
	khilman@baylibre.com,
	jbrunet@baylibre.com,
	martin.blumenstingl@googlemail.com,
	carlo@endlessm.com,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com,
	ShanShanZhang <shanshanzhang711@gmail.com>
Subject: [PATCH v3 2/2] mmc: meson-mx-sdio: Handle command IRQs in the IRQ thread
Date: Wed, 23 Dec 2026 11:23:07 +0800
Message-ID: <45cc385e0f4acb0495ead182cdf197e64780acda.1797996154.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797996154.git.shanshanzhang711@gmail.com>
References: <cover.1797996154.git.shanshanzhang711@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_192341_146665_F6EF7722 
X-CRM114-Status: GOOD (  15.94  )
X-Spam-Score: 1.5 (+)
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

The primary IRQ handler takes irq_lock and accesses an MMIO
regmap protected by its own lock. Both are spinlock_t locks,
which can sleep on PREEMPT_RT. Since the driver requests
IRQF_ONESHOT, the IRQ core does not force-thread this primary
handler on PREEMPT_RT, and those accesses remain in hard IRQ
context.

Use the default primary handler to wake the IRQ thread and keep
IRQF_ONESHOT. Move status reads, response reads and interrupt
acknowledgment into the IRQ thread, removing the command handoff
between handlers. The IRQ thread still reads the response before
acknowledging the interrupt and synchronizes with the timer
before starting the next command.

Found by static analysis. No runtime trace is available.

Fixes: ed80a13bb4c4 ("mmc: meson-mx-sdio: Add a driver for the Amlogic Meson8 and Meson8b SoCs")
Fixes: 59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register access")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mmc/host/meson-mx-sdio.c | 29 ++++++-----------------------
 1 file changed, 6 insertions(+), 23 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdio.c b/drivers/mmc/host/meson-mx-sdio.c
index 1ee0d28db100..83ae13106092 100644
--- a/drivers/mmc/host/meson-mx-sdio.c
+++ b/drivers/mmc/host/meson-mx-sdio.c
@@ -119,7 +119,6 @@ struct meson_mx_mmc_host {
 
 	struct mmc_request		*mrq;
 	struct mmc_command		*cmd;
-	struct mmc_command		*irq_cmd;
 	int				error;
 };
 
@@ -401,38 +400,23 @@ static void meson_mx_mmc_process_cmd_irq(struct meson_mx_mmc_host *host,
 static irqreturn_t meson_mx_mmc_irq(int irq, void *data)
 {
 	struct meson_mx_mmc_host *host = data;
-	struct mmc_command *cmd = NULL;
+	struct mmc_command *cmd = NULL, *next_cmd;
+	unsigned long flags;
 	u32 irqs, send;
 
-	spin_lock(&host->irq_lock);
+	spin_lock_irqsave(&host->irq_lock, flags);
 
 	regmap_read(host->regmap, MESON_MX_SDIO_IRQS, &irqs);
 	regmap_read(host->regmap, MESON_MX_SDIO_SEND, &send);
 
 	if (irqs & MESON_MX_SDIO_IRQS_CMD_INT) {
 		cmd = meson_mx_mmc_take_cmd(host);
-		if (cmd) {
+		if (cmd)
 			meson_mx_mmc_process_cmd_irq(host, cmd, irqs, send);
-			host->irq_cmd = cmd;
-		}
 	}
 
 	/* ACK pending interrupts even for a duplicate command interrupt. */
 	regmap_write(host->regmap, MESON_MX_SDIO_IRQS, irqs);
-	spin_unlock(&host->irq_lock);
-
-	return cmd ? IRQ_WAKE_THREAD : IRQ_HANDLED;
-}
-
-static irqreturn_t meson_mx_mmc_irq_thread(int irq, void *data)
-{
-	struct meson_mx_mmc_host *host = data;
-	struct mmc_command *cmd, *next_cmd;
-	unsigned long flags;
-
-	spin_lock_irqsave(&host->irq_lock, flags);
-	cmd = host->irq_cmd;
-	host->irq_cmd = NULL;
 	spin_unlock_irqrestore(&host->irq_lock, flags);
 
 	if (!cmd)
@@ -681,9 +665,8 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 		goto error_unregister_slot_pdev;
 	}
 
-	ret = devm_request_threaded_irq(host->controller_dev, irq,
-					meson_mx_mmc_irq,
-					meson_mx_mmc_irq_thread, IRQF_ONESHOT,
+	ret = devm_request_threaded_irq(host->controller_dev, irq, NULL,
+					meson_mx_mmc_irq, IRQF_ONESHOT,
 					NULL, host);
 	if (ret)
 		goto error_unregister_slot_pdev;
-- 
2.43.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
