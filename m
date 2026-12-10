Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925C5606A685
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 07:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HJeTqaUB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jyoh229Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JYNNaYs5nRsDN5aFj2QIWKsML9ZnH8dw4eMT53XKUlU=; b=HJeTqaUBkeX9Hlh2K7Im57zrW9
	oWpjkRFKmfSS5fQxzUnIrfT+dsO3L5Ah5s1R10ZeYPblRttxqPWDrxBwLnieyk9YCj4ZC32NCv2hH
	ksk9SnZw9msS72wJwkphtCBQoEd2o7GXED9R5nXKR0d9gUFS4c+kwi8g7ouvRCitrZOUa7G84hqHL
	rzEPZsFsol2KtjgPsiJBCVW4p//wz4TaLxf/OdPPytCz22vQJNdeEawVT8aeJ89LKpuRLPqmZpL9x
	2EHSf3cassymvFnH8VNzhp5irAEL2wmNFTyiLi8RXY1wiOg4JYn6LNhOJ0N4EKAC/i5ZtnoEPxKOR
	dJjYenSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYAg-0000000E0gx-47OJ;
	Thu, 10 Dec 2026 07:02:30 +0000
Received: from mail-pj2-x05.google.com ([2607:f8b0:4864:39::5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbYAd-0000000E0gF-2PZn
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 07:02:29 +0000
Received: by mail-pj2-x05.google.com with SMTP id d9443c01a7336-2efb7c0225bso2826295ad.1
        for <linux-amlogic@lists.infradead.org>; Wed, 09 Dec 2026 23:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886145; x=1797490945; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R4czMOo0pw99pHJupovi2XCMj2rSOgGrV85+5KgdPOU=;
        b=jyoh229ZhJBvClqSfbNLGDSfSnzTEDZMeFK3zX/6LxPdStoEtgcugcppoh1V8TpVIR
         gXyd4SthqW68UQrHeHbDyP38Kph1RTGRqW0EJZwNd27o0THU6RF1KiHydtiDKFyL44DY
         rdrONE8OpQP/i8vxPSZbG0wmVy/DFH7I4I8ODqO3JTfPFyh3Krd2CfFOMLTQrpGVPm0p
         5G7wjzsHRuQ5gjEWr0uJ5Q3wOpAQppxYicNgBdwzl+K66QpEg7roFvt9kpIlVbdc3goy
         b6d7WWGWPrYIOYQvcqmNJB76QiqAFXbg/lwL/huylJVGyGBSUvI2dz1zxARxiKnZ3hhl
         hOvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886145; x=1797490945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R4czMOo0pw99pHJupovi2XCMj2rSOgGrV85+5KgdPOU=;
        b=tYn3kNyxmr/q9Jwqx+tnwSf6lCoOdWgB7ba59ECpgrwcbVBBcAwwfgkFhdaiBhkck5
         aFnVE4NcG24BIq71kiXe5Kd5Wn5QGpOSnZ+5h3IQXoZspGvxH78svbNYygwvwGVKwxMs
         JgJL0rHR5NKg+q3TCiibfuv9EX9CAruqR4GMpHDgq1LvhTCWtzDcCFJYzWuSyZOj/bWI
         IL1SvikRfx+mjlegJSYy6GFBox2wxfoMdmTB8qe+hBQKduyYF0lqpdAYDlFiZ8K8XmxZ
         lLaY/SXZYE9i4o3PWuQ0WaoWQwhgqy2DZVBywdoyzeQIuoHAw0Nv84EnEe9uU6c+b9G5
         IXkg==
X-Forwarded-Encrypted: i=1; AL+hErFam+tH6jl1sHbes/FnKcm+ZgvmgMF3ERFxUkrD475Sb7czD/a3iR8rLkuoRXyRXbfnGdXxxHCOcR7g3x/o@lists.infradead.org
X-Gm-Message-State: AB4q+uGMplhGlgSXWpVIRXSVr6W5vD+/CqyGKQ12htn6Ya6JtTx22JMM
	qU35L0SCy+7t6iFc56+tgrSa3fvBjoq3nVLlZLntOCoeyifhBbWexLFj
X-Gm-Gg: AZFdTZeLUKcTfP8x9WUNzsKSimyRb5e+HlPOEnk6rzTfyMMAlzZfpz0kkGXlsfAa/M4
	fM3i/DT0H/YR5qgraLAwJfJYiFVHQbpQnDbzU9few0/jkrNImvTKL82g/vTnfp4Go7ezEYney9S
	uaEqwaHXx821BL2Qi6bcqNcfKL918koSyLvTagTeNQajpzsPVPYDQPjZ+ZwFnSfYFX6lrSHm7MH
	z41RLxjS508rCnLroYDKrVSOyUlWqrJQDIc2lkXSzoxU5RUQbjjFqbT2H5dXT4gpGFnWcXGaP1g
	/AU+u7f3q91Arl+pafz1iV0OugoaXJYBvdtXmYFlrKkJdhKvW3ouUr3uQ+jP21v4y4QWAGzpZrR
	KN+2Ws6AxKlvBjQjC2Byy+OTypExtJgNxDcJm1U4CPH+nJ8CCfLpqFf/n1snubdEsBJAAL442tO
	6U5GN/KRhfp5b4b6JrVWf2B+RCMwfdURy0SlbKDKgGztIzz2Mfy8l+7jQwP1HjyhWvpcDKdkjlv
	UoGpSJeMX8l7WIdULVyo2qdyx2OB5QGj7fNVKJ3/4lqQVyYobeVx2fKd+0XW0u4rXZHahyOyjCG
	1wM6udQa2hup1JLZnZ3YFOMSK16unLgVuFwLqmZyaFqtTEGw+0NhfNMyWFzPmVpNBB5h5qigKn2
	18P2a/a37AgxRF4VtQY8m90clM1yvZB5qwp4qd2uS
X-Received: by 2002:a17:90b:58e7:b0:3ac:860e:1af9 with SMTP id 98e67ed59e1d1-3b89d15c20amr1151789a91.41.1796886145418;
        Wed, 09 Dec 2026 23:02:25 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-18-166-118-38.ap-east-1.compute.amazonaws.com. [18.166.118.38])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35858asm2543802a91.4.2026.12.09.23.02.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:02:25 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded handler
Date: Thu, 10 Dec 2026 15:02:07 +0800
Message-ID: <20261210070207.367475-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209161130.Qz2Vnt0p@linutronix.de>
References: <20261209161130.Qz2Vnt0p@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_230227_633508_8DBD55BD 
X-CRM114-Status: GOOD (  15.12  )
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

The IRQ is requested with a primary handler and a threaded handler.
The primary handler reads the ICTL and ISTA registers through regmap
from hardirq context. The regmap uses spinlock_t by default, which
sleeps under PREEMPT_RT.

The IRQ is not shared, and IRQF_ONESHOT masks the interrupt while the
threaded handler runs, so a separate primary handler has no advantage.
Move the status decoding into the threaded handler and request only
the threaded handler. This avoids regmap access from hardirq context.

Keep use_raw_spinlock for the regmap; it is not harmful and keeps the
MMIO accesses atomic-safe.

Suggested-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- Merge the primary and threaded IRQ handlers into the threaded handler.
- Keep use_raw_spinlock for the regmap.

Link: https://lore.kernel.org/all/20261209034654.237594-1-shanshanzhang711@gmail.com/
Link: https://lore.kernel.org/all/20261209081634.ZQ9pFasM@linutronix.de/
Link: https://lore.kernel.org/all/20261209161130.Qz2Vnt0p@linutronix.de/
---
 drivers/mmc/host/meson-mx-sdhc-mmc.c | 32 +++++++++++-----------------
 1 file changed, 12 insertions(+), 20 deletions(-)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..85cb7f5a9914 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -62,6 +62,7 @@ static const struct regmap_config meson_mx_sdhc_regmap_config = {
 	.reg_bits = 8,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 	.max_register = MESON_SDHC_CLK2,
 };
 
@@ -534,11 +535,11 @@ static u32 meson_mx_sdhc_read_response(struct meson_mx_sdhc_host *host, u8 idx)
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
@@ -546,6 +547,10 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
 	if (!(ictl & ista))
 		return IRQ_NONE;
 
+	cmd = host->cmd;
+	if (WARN_ON(!cmd))
+		return IRQ_HANDLED;
+
 	if (ista & MESON_SDHC_ISTA_RXFIFO_FULL ||
 	    ista & MESON_SDHC_ISTA_TXFIFO_EMPTY)
 		cmd->error = -EIO;
@@ -565,19 +570,6 @@ static irqreturn_t meson_mx_sdhc_irq(int irq, void *data)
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
@@ -833,9 +825,9 @@ static int meson_mx_sdhc_probe(struct platform_device *pdev)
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
