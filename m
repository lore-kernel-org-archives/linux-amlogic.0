Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484C3606A31D
	for <linux-amlogic@archiver.kernel.org>; Wed,  9 Dec 2026 03:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W+F20a/Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wm+Ss1Jt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qNmQeWxQ6qrxJKiRXRDI+IgwuZ+CrNFrDI3c6ieQah4=; b=W+F20a/QytB0Za41jSmjejes+u
	sTX6jXrRpnfNGe4IVghaDUFldhGJ7n6l6fz+PCtgL7f7W5prAmWyqftItnFuHnIHNZQt70pw6Qh2w
	2qq1QMADWllNBWZ/ZJ5c2atyZ0zPmxFCitdxK0f/AlfZz4uVV7F3IagiNv1bBgbiboGy8eYOOzSyV
	N1xtxYQyHlAjXXlbfUt+Zg6aHgc329mM+5uw3605ldXYxkmglMJPbt5QUL1YNZSynYVOoloKXWL1V
	YhvlmivkT0MKGC907cSLGWwDtJR8Tvh4LefdVF1/Z6tlKU7MRwDp8kj+8NoP5MgMQbXcq724zEi49
	6mU4yYfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb8eB-0000000AnjG-02nv;
	Wed, 09 Dec 2026 03:47:15 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb8e4-0000000AniZ-0mxR
	for linux-amlogic@lists.infradead.org;
	Wed, 09 Dec 2026 03:47:10 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-ce1525052a1so173276a12.2
        for <linux-amlogic@lists.infradead.org>; Tue, 08 Dec 2026 19:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796788027; x=1797392827; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oaKb4wVARVcdcqUrAoso27Tl2fhtuC3ugYnblQp5cEc=;
        b=wm+Ss1JtClxdqykAE8gNpPYFpZkU1nzZAcWWkDYLLIn0EC7zevTck4w69I7p9Y+tKw
         NGjIvw3xtVtWyBcAF9PUDRe+jczCBmWGik6X5vqrZwJrkCyZjLHnGyyaZMCgjC0l+ooE
         viOzUnAm7qPLKL3bbbXw6HA+Y3mLJOH41VfLzD1k/lqCnTwzRHhrhwtenabR3zSuBrxR
         4T49lNb0KyoA6zgYm2acVSDOrthrhDGGSzvS3kewGLknv4B1HrN5m6rZT4fG6/UELRKB
         vp2okKUx31lAiByYU3wmw7f2JxkKHH6UTIqDGIhodYiBgR/6mqfEkwalndklFHKYpcbL
         31hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796788027; x=1797392827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaKb4wVARVcdcqUrAoso27Tl2fhtuC3ugYnblQp5cEc=;
        b=b2YWdypD0TlSgXvB3t5hplt6EgJ5XqT7VxZ4ZSlAl44vOm3iaA4Xn8OBUFjUOm24/5
         /YJr8lHLa48/6pl4uAwL/S+nl6KJs1t0ge6J76HGgCZTGKQ3XQ1kpEnz/6onAiW9WQWB
         X4NmyUvDOjPrzQtzX5W3dh74gmfLs5updKR0tzrdkOnze951dw6rhqx3EZTTkk1u6awp
         78Lt9aR5WjJ3aUHKLkbGm3BzRuTmftgIsqICz3PB52G2xjbPortHHSPEcNPe8Wqj9HaW
         K0fqT9otk0NlodAt4ep7jJvFnZWftMS2jCdL6cGNeugq+MzAMfoqsyt95cP5A6b6t589
         Qg9Q==
X-Forwarded-Encrypted: i=1; AL+hErGcS115TiPgnDXGaisw8DbWs8PWHB/35/7t+6avwdfZ7+WWdoYXyaQ0b0eRe70kbVHEJpygwDf5X/xfN2em@lists.infradead.org
X-Gm-Message-State: AB4q+uHa8dVP5WC0LjO+s91pQBrOKFicW9QHCAbl+Q1EkthbTxN2PoM+
	uagtaxFobNqMHzJX0LazRedetwH9vCoQdHLw5KRdVMbgMz9he5cm8Je8HyQMYTatwe6UD3Z9
X-Gm-Gg: AZFdTZeNmRH/ACbnkIHHl5vymjcJ7I1AzGtX0lsYdbtS6YpsjEvxVSF2fWYpuz4fZm2
	7T5KHyDcDg8IXHKED2e/2urxmMN0QLgXb+EEAdtbRZTYdA6V/Rc9hYPrJS5XGuWw47sqTmLYhpT
	e6WA0dkopPVHiQ8O/BVyJwg51aom1nEBjDoGK1vfiEpyNHGiv2U2o/C0S7WEjcPUu0PcAE+vu0z
	/rYaRBJICFEy3IXNg9O/rQXB6IOjMfxE1lJOUt2wvDuKhPOA15jzOqZ3g37oAwOsdLt1Lp83Ma2
	74quOTYtv1a69YSGD71c5lMtjnIEQPXP6Via1sfNZ1KQizvavIxbm200B1KARxp4e5lXXbvicRm
	Wez1QtUnXqewf3rMjmyHfEer6gU+6MGOPMqc1tHoAjI5V5BPwbadeiP/CQmq6e62T2gjBMUENsb
	FghdBCyF3h76FWkaJJ7v9yblEW9Wan3S7wPyJdcmkVgX5wpSqbooPb9zWTc/dXZgj1uZPAHo9/q
	2+YooGumWNIyEnS2yhpvU6eRadT/5TaZK1SVnuDd6pY3jzkZ4KANbgev/fw1yvlCV1S4TOz0xF5
	6Z0v4kx8tiGhxJuXlfcqSpsmpQ==
X-Received: by 2002:a17:90b:1345:b0:3ac:adce:60ad with SMTP id 98e67ed59e1d1-3b86f59470bmr1565223a91.22.1796788026759;
        Tue, 08 Dec 2026 19:47:06 -0800 (PST)
Received: from shan-YTG-XXX.. ([2a14:4900:2208:6a2::642])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8845fa8cfsm84835a91.8.2026.12.08.19.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:47:06 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: [PATCH] mmc: meson-mx-sdhc: use raw spinlock for the regmap
Date: Wed,  9 Dec 2026 11:46:54 +0800
Message-ID: <20261209034654.237594-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_194708_291325_AE35F751 
X-CRM114-Status: UNSURE (   8.89  )
X-CRM114-Notice: Please train this message.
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

meson_mx_sdhc_irq() is registered as the primary handler with
IRQF_ONESHOT. Handlers of such irqactions are not force-threaded on
PREEMPT_RT, so it runs in hardirq context.

The handler reads ICTL and ISTA through an MMIO regmap. MMIO regmaps
use a spinlock_t by default, which can sleep under PREEMPT_RT.

Set use_raw_spinlock so these atomic-context reads use a raw spinlock.
There is no functional change without PREEMPT_RT.

Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogic Meson SDHC host")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/mmc/host/meson-mx-sdhc-mmc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mmc/host/meson-mx-sdhc-mmc.c b/drivers/mmc/host/meson-mx-sdhc-mmc.c
index fb49ea71289e..059a5f2b2949 100644
--- a/drivers/mmc/host/meson-mx-sdhc-mmc.c
+++ b/drivers/mmc/host/meson-mx-sdhc-mmc.c
@@ -62,6 +62,7 @@ static const struct regmap_config meson_mx_sdhc_regmap_config = {
 	.reg_bits = 8,
 	.val_bits = 32,
 	.reg_stride = 4,
+	.use_raw_spinlock = true,
 	.max_register = MESON_SDHC_CLK2,
 };
 
-- 
2.43.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
