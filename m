Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C2F606A31D
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 12:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y+5gi8B8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZUNjL5a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TBiNeKhzqwzt4/GQxaB1kwurWN6Mi5d5r6SRqg1LL5w=; b=y+5gi8B8qjv8duuPEjGjC6V4xd
	yXlRRgbJ698BK/4r0AqoHXJsXW/0yg5In4DDpUqC6jPSkwQX6Dsieqz57KkWyh2xqHoXTrETGFFEq
	+yhdVvSJadsl3KPho6P7zYcVHkJTqaQixDJyYCsHgenMU4e9M3GmHgPDNChkT1u/gBe+n0dFnUlAm
	d7sd2Vc0z1G3n3wECyicUojDMCa5o6/6Jy5xjZWkCs/PgfBdOXO23UHWHjgZWl4jXQEVOOwgabEGz
	yS1Q8RkVuYOV8aLXRiNu8nK4Y4LE8esSxKufbfwxeClmg3lWvfOm/vyKy5+7scfUQrzTnHSX0ueHl
	IslYr8Dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcikr-00000004oeC-0hnp;
	Sun, 13 Dec 2026 12:32:41 +0000
Received: from mail-pj2-x03.google.com ([2607:f8b0:4864:39::3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xciko-00000004odV-1bD8
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 12:32:39 +0000
Received: by mail-pj2-x03.google.com with SMTP id 98e67ed59e1d1-3b50fdbb269so541943a91.1
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 04:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165157; x=1797769957; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Kea7vPW8VHIJVTsKueqZfe2vYPiiKGzE0oeZNlUAg8=;
        b=qZUNjL5ajIuaCAI4HuPovufxZACT7+IS20QhlRopSrwxbakX3ORr1dmgtIbUflS3eF
         GbxmJiwGaM/JROXfG32e3/2/xH6yOEeDY/uuRksrxe8HodcLGHUCEZlMJTe1DM2Xb9Ug
         +hp8X37R86QNqhjraEDE5ha8kJRMzh/lRDVwKMu9FS3ab+ub9fVPhKnPj0qbXm5WJ/fo
         izX89LI8IhNeIgvBK9IbaxujCYo8nlPEr+mHzRVfYFkLE8QcYUIZaq++5uDMRn9NszB9
         lhPlBwJ2J+amXWmSwioWA5tcmAQTKXqhzxmJ7AuaEMF4NFDfHHdsigYCp78F0IhZKpKU
         0uNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165157; x=1797769957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2Kea7vPW8VHIJVTsKueqZfe2vYPiiKGzE0oeZNlUAg8=;
        b=szm/UrDXeehlq4WPKBNsZ86RLdmVzc9gzuCxG31uovOgGzVMAGjzMZlS3vzEAzj1bB
         oGbTBwWwqVgVc6pbJxDSZ3ocUOS41EIFguicZU7EyGisAtXJi/ydaTIvZJhMldQ1IISz
         j6eqeDq3LP4WnhIogBxC2Cx3VTtXGpA3fB5QTQk5wuZtHuOLaa9uQCHQ3lkaltsdDbXQ
         cCO4lwZAyzThTDYRem72ebQF/nz5TnuGmemPwGLiIDwEAD6KUYomJj0HKH5XfFkzUhdK
         nJuKeUE6oDDzsGA0kODy3LMWo3s2wNe6FRbNa+B4TFVsGwE0IZATikSt1ezT32wg8lWS
         18LA==
X-Forwarded-Encrypted: i=1; AL+hErH9NV8HtiLrdLRSEDgON9sckqreIwV1ltnnfyxTy4lSMTru+sBE+DMJj4V8UOmyyZkFKDR2VOXPAbbShXxe@lists.infradead.org
X-Gm-Message-State: AB4q+uFQkxFR4JEHWt3jJd82VMiodF19DlBE9vL3I9gJSHwfs85K/fPE
	9epSEMmET/ecN2WVZ28ykLmoyQu5pqCcuR6j2iNtr+fqHyW6wSZtbUUq
X-Gm-Gg: AZFdTZfN67RRk6tOw+HMn42e1K9m/hMbSzxKC/1/OxsEMCVXGMpsKyRxhWgK/xxCWdD
	ZD9EyDoeV+RYzaApPHEqaFbFrpwcrYKdnXFZIa3VuoNe60UPXnOLA4RQS7MdB0rAUWYEb3v43sL
	/VAqH+nTABuzwicEGx9kBYF/8IT4purUcF4Hh3rnR6U2VXaz5CAMtzriFH3t5+rpBBMzkJybj4N
	R2k+8f4aRv54zHwghlvWd08QSykjyT0mq1E75j741TghPEwRH+1JC3gQaSrLiqGy5d18XH+RM8d
	78UnAavrJAiDl6s2kfi1jPUMXF61djMP24UZH0ddLoJEUfDtKqC5spA6m4rday1uuxqfo2ptNPh
	7qAmVNadVoVeU+geP/XPd+cgy2ePsqcv/o93x9UKzmOvLR16aksA3Oe+F7i8iA+clvLzFQIe6bv
	jd4ZwINMpi3kLHkI/A4NUcXoA8lwCN2vYQQhsEC8n93gUzAo6bqotPm1lMgN8v2oKsvdrgqHSjs
	DR74HkBImfVkDl1/0uAdRyI6lfwMvSVp3lYLK6qXvJIAHYRAlw4JFdfsi8dUv6qRXUHOrnGY3cX
	I9hraUY2dykKUA9LKIchU3KwJVg6GbedLvV3kCHO
X-Received: by 2002:a17:90b:3fc3:b0:3b5:b5f3:5305 with SMTP id 98e67ed59e1d1-3b8e05dfd4emr2777065a91.16.1797165157462;
        Sun, 13 Dec 2026 04:32:37 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.167.226])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4536080dsm1344187b3a.36.2026.12.13.04.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:32:37 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] mmc: meson-mx-sdio: Use raw locking for IRQ context
Date: Sun, 13 Dec 2026 20:32:22 +0800
Message-ID: <20261213123222.218791-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com> <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_043238_424497_60A525C9 
X-CRM114-Status: GOOD (  15.87  )
X-Spam-Score: -1.9 (-)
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

meson_mx_mmc_irq() is the primary handler of a threaded IRQ, so it runs
in hardirq context.  It reads the IRQ status and command state, reads the
command response if a command has completed, and acks the pending
interrupts through the MMIO regmap.

On PREEMPT_RT the default regmap spinlock_t is sleeping, so those register
accesses can sleep in hardirq context.  Set .use_raw_spinlock in the
regmap config; the MMIO bus uses fast I/O, which makes regmap select the
raw_spinlock implementation.  The critical sections only perform short
register accesses.

host->irq_lock serializes the command register sequences between
meson_mx_mmc_start_cmd(), meson_mx_mmc_irq() and the timeout callback.
Since the hardirq path also takes it, convert the lock to a
raw_spinlock_t and use the raw lock variants.  Behavior on non-RT builds
is unchanged.

The threaded-only pattern cannot be copied from meson-mx-sdhc.  The SDHC
primary handler only records error bits before waking its thread, while
the SDIO primary handler captures the command response and ACKs IRQS
under irq_lock; the SDIO thread then starts the next command or completes
the request.  A threaded-only conversion would move response capture and
ACK into the thread and needs additional guarantees for ARGU lifetime,
ACK semantics, timeout ownership and ordering before the next SEND.  Keep
the current state machine and make its existing hardirq context safe
instead.

Fixes: 59472e8c2943 ("mmc: meson-mx-sdio: Switch to regmap for register access")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Explain why the meson-mx-sdhc threaded-only pattern is not a drop-in
  replacement for this driver.
- No code change.

Link: https://lore.kernel.org/all/20261212055706.33695-1-shanshanzhang711@gmail.com/
---
 drivers/mmc/host/meson-mx-sdio.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdio.c b/drivers/mmc/host/meson-mx-sdio.c
index 5d48c8e7fbf9..b3eafed1826f 100644
--- a/drivers/mmc/host/meson-mx-sdio.c
+++ b/drivers/mmc/host/meson-mx-sdio.c
@@ -110,7 +110,7 @@ struct meson_mx_mmc_host {
 	struct clk			*cfg_div_clk;
 	struct regmap			*regmap;
 	int				irq;
-	spinlock_t			irq_lock;
+	raw_spinlock_t			irq_lock;
 
 	struct timer_list		cmd_timeout;
 
@@ -201,7 +201,7 @@ static void meson_mx_mmc_start_cmd(struct mmc_host *mmc,
 	send |= FIELD_PREP(MESON_MX_SDIO_SEND_COMMAND_INDEX_MASK,
 			   (0x40 | cmd->opcode));
 
-	spin_lock_irqsave(&host->irq_lock, irqflags);
+	raw_spin_lock_irqsave(&host->irq_lock, irqflags);
 
 	regmap_update_bits(host->regmap, MESON_MX_SDIO_MULT,
 			   MESON_MX_SDIO_MULT_PORT_SEL_MASK | BIT(31),
@@ -220,7 +220,7 @@ static void meson_mx_mmc_start_cmd(struct mmc_host *mmc,
 	regmap_write(host->regmap, MESON_MX_SDIO_EXT, ext);
 	regmap_write(host->regmap, MESON_MX_SDIO_SEND, send);
 
-	spin_unlock_irqrestore(&host->irq_lock, irqflags);
+	raw_spin_unlock_irqrestore(&host->irq_lock, irqflags);
 
 	mod_timer(&host->cmd_timeout, jiffies + timeout);
 }
@@ -406,7 +406,7 @@ static irqreturn_t meson_mx_mmc_irq(int irq, void *data)
 	u32 irqs, send;
 	irqreturn_t ret;
 
-	spin_lock(&host->irq_lock);
+	raw_spin_lock(&host->irq_lock);
 
 	regmap_read(host->regmap, MESON_MX_SDIO_IRQS, &irqs);
 	regmap_read(host->regmap, MESON_MX_SDIO_SEND, &send);
@@ -419,7 +419,7 @@ static irqreturn_t meson_mx_mmc_irq(int irq, void *data)
 	/* finally ACK all pending interrupts */
 	regmap_write(host->regmap, MESON_MX_SDIO_IRQS, irqs);
 
-	spin_unlock(&host->irq_lock);
+	raw_spin_unlock(&host->irq_lock);
 
 	return ret;
 }
@@ -457,13 +457,13 @@ static void meson_mx_mmc_timeout(struct timer_list *t)
 	unsigned long irqflags;
 	u32 irqs, argu;
 
-	spin_lock_irqsave(&host->irq_lock, irqflags);
+	raw_spin_lock_irqsave(&host->irq_lock, irqflags);
 
 	/* disable the CMD interrupt */
 	regmap_clear_bits(host->regmap, MESON_MX_SDIO_IRQC,
 			  MESON_MX_SDIO_IRQC_ARC_CMD_INT_EN);
 
-	spin_unlock_irqrestore(&host->irq_lock, irqflags);
+	raw_spin_unlock_irqrestore(&host->irq_lock, irqflags);
 
 	/*
 	 * skip the timeout handling if the interrupt handler already processed
@@ -633,6 +633,7 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 		.val_bits = 32,
 		.reg_stride = 4,
 		.max_register = MESON_MX_SDIO_EXT,
+		.use_raw_spinlock = true,
 	};
 	struct platform_device *slot_pdev;
 	struct mmc_host *mmc;
@@ -660,7 +661,7 @@ static int meson_mx_mmc_probe(struct platform_device *pdev)
 	host->mmc = mmc;
 	host->controller_dev = &pdev->dev;
 
-	spin_lock_init(&host->irq_lock);
+	raw_spin_lock_init(&host->irq_lock);
 	timer_setup(&host->cmd_timeout, meson_mx_mmc_timeout, 0);
 
 	platform_set_drvdata(pdev, host);
-- 
2.43.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
