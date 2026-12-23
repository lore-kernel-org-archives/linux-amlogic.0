Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8556606A31A
	for <linux-amlogic@archiver.kernel.org>; Wed, 23 Dec 2026 13:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V8IizazN;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=a9KVHY3S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=07n/hB/S1cpwPAobRWcWb9H+Zo0CRr2K51xSLnKlNPU=; b=V8IizazN3SmAReyQVhF16Tc5AK
	e3YF+mvFk4LB1xVarYUQ8QguX/gJeuP22rzTZEk9na9+wf85n7LKl1lVfbFnvXeNOBVERSJTnh+NJ
	AMYvWm7im2bsEVE/gMqSg9nUKM9F5vC0PIXLiTIDVzFvCYK/8gAtNlOcoNMMy2L7sgdvNJayLztPf
	XbN56N7aE7O6rkkTD7Q3pgKStzYPASmhl+GFIfS9qxYPrLyIHM2oOBjbX8GnyWWKzDU436saMD1D9
	qGzlouswEIYJ+QEvVX50IlIIK4eOIGlzS8Nf5brdP/32M6Xmw20t5cbRC+NGOkRS+zREqhD06bD0F
	Ugao4C+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgM5j-0000000DRDO-1ZJr;
	Wed, 23 Dec 2026 13:09:15 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgM5h-0000000DRD8-3vmK
	for linux-amlogic@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:09:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=8gYx+SD5bjSQyEYnuYjmb3iXFEMbNgR6FQ/8nvzNCd4=; b=a9KVHY3ShLj3Z4e7XF/bk1RALa
	8F3yjMhxA1u6Jwk+LSEkHGc1G6pzioeXV40j0LBwrzoS6cEtcWnrvyb1CtafQlYWEqhdqkh/IimiG
	2lUqiZkS1ZKReqe88dfE9cs/LDZeDZgW3yVvvLIz3ZP4ItiIvd7khnOk1xHFspzrZ5+HyQwriXuCf
	4E4bL29t7NcxGVRpmnRLxtvEZX6D9Yxq2OLIxn19EqSWDTp3Yial5Zf4U/2NzwRDs+VStiTkbgW83
	EXnWY1Nj/QpoKZD4PqJhdQKrg0UiT5xqdqxB3zTBc36sLzyYjti0CSQnrPumPytuOqQ3g28VErh69
	e3U4Oitw==;
Received: from mail-wr1-f46.google.com ([209.85.221.46])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgM5f-00000008JxO-0fkV
	for linux-amlogic@lists.infradead.org;
	Wed, 23 Dec 2026 13:09:12 +0000
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso1043754f8f.3
        for <linux-amlogic@lists.infradead.org>; Wed, 23 Dec 2026 05:09:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031349; x=1798636149;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8gYx+SD5bjSQyEYnuYjmb3iXFEMbNgR6FQ/8nvzNCd4=;
        b=N9sYQzT/C/rJEkb/+NdDKsAsJAzvRhYQ6iW0G5Vxdy55ESziCfGoiy1cMM6gdvgvv6
         G5XBpqFGXBe0yEG+fLbr9XuPbABTLZul/slNhjLC4QFqheu9nkwpWfVH2QWI9YaBanAt
         aVwuPFd4kwtCQvktS8ncmrYLSfMqkdvzbHU+5dgu3hQRz5UfMU3BTJpl3pN8ys1NVpjY
         d1d4QaG/SmZyG538BY9X/z9E8RiMbnnWC8ZcDASJjf9I5KPtfpO/E9MmbHUs/Rdt+cqN
         AjZsGogyj75h45bwARwME4UM/t19hk9r00D0pHVCgWZinlYBUJ0XjuViTods2DoF4BGE
         gMaQ==
X-Forwarded-Encrypted: i=1; AL+hErE3DGcRLoZq2iWcvTus4/Pgz8LGV7vmUOkOf4kSap92ctr2Wfh64iZJxxKSFBP8MvpdR3f7nSNmnCcWECol@lists.infradead.org
X-Gm-Message-State: AB4q+uEUbCgDoXE0wMPcGWNZd38CYAF4ogibxdXGqDngMbUcP/7w/y/M
	DE0/lyVR5z0FfAfhPsM1O46Y1T9ym27Z6z+3AfjmgdT1T+SID8hP9wu/
X-Gm-Gg: AZFdTZcRt+FcADqTKcMd4dKBEUF4b7Y4BbCkTkxopbsV37i3BaX1e1VZbgh364b2abo
	SbjXgdfXQ9/UrVgrE3yVBfY/l/6LSvwWRIvvil37vWgAfyUOzWyNOIygNXXX3W12Z1Pqun4ws+A
	0K4tnJtGGphtlvkawDg1IitRy1i859qllRrvCdvcpD02ELhMdAedq71gz/jMfSx0cXOgaGH8z0G
	m5oPo7Mk2Xb+EA/MKda+lw8X9Vr/HZb4wlSqiZF7huHsG0Q+vW72omwLH5+5Xo0j6vMQHmPsupM
	afdI/Vbcr6JrqztijyjmlNnNshR6txBQeqXRgMTjEzbPG4jvePIkXiaxcnHCIu7P4o9swTLh+Ya
	tMFOw5AV6jxHYpBy9asThyF0/2kU73+OMamu/0FxjGCajMp2hPc+z2+mqU3aMCX0osbh7dUx1KZ
	axM117k3VONyF9gq9d6WDsNAIxnoGbP6A3A+vfINXdHFzkC/YTD3r8WcutuYuoC76a4BQyT6Pic
	jaRtcwX72xXrFlcs+5ZCI0LObUQXOQjXytzVZ35VT5FwQ3AlrTpGIt4NnjNvF9o2HzBnWc6CyMT
	RyXwe0eTTU0+Ffm/pR7VE0xOMxezLCXvHngiolBUtpuHg3EYfAgxWNhuhvjM/OziL5j1DiuXWob
	929p+e4job3T6v7cQh7tR7aSn+/vFQeEMqJCXSFRZHNlD8Q==
X-Received: by 2002:a05:6000:3103:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4effe8b8d6bmr10845405f8f.37.1798031349203;
        Wed, 23 Dec 2026 05:09:09 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13c5eb94asm6149463f8f.43.2026.12.23.05.09.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:09:08 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT 4/7] drm/meson: vclk: convert to CCF
Date: Wed, 23 Dec 2026 13:09:06 +0000
Message-ID: <20261223130906.1093578-1-tanure@linux.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222-aml-drm-to-ccf-v1-4-da0a6effd5ab@aliel.fr>
References: <20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr> <20261222-aml-drm-to-ccf-v1-4-da0a6effd5ab@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_130911_250581_F436C8E2 
X-CRM114-Status: GOOD (  17.78  )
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

On 22/12/26 23:29, Ronald Claveau wrote:
> -	regmap_update_bits(priv->hhi, HHI_GCLK_MPEG2, BIT(25), BIT(25));
> +
> +	if (priv->venc.vsync_clk_enabled)
> +		return 0;
> +
> +	ret = clk_prepare_enable(priv->clks[MESON_CLK_VPU_INTR].clk);

I tested the series on a Khadas VIM3 (G12B) with CCF v4, Jian's
meson_refactor_n v4 and Martin's DTD patch, on a4b9f7723cd9.

The board hangs or panics at random during boot:

  BUG: scheduling while atomic: swapper/3/0/0x00000104
  Call trace:
   __schedule_bug+0x58/0x80
   __schedule+0xa8c/0xfd8
   schedule+0x3c/0xf0
   schedule_preempt_disabled+0x2c/0x50
   __mutex_lock.constprop.0+0x498/0xd90
   mutex_lock+0x50/0x70
   clk_prepare_lock+0x44/0xa8
   clk_unprepare+0x30/0x58
   meson_venc_disable_vsync+0x48/0x78
   meson_crtc_disable_vblank+0x30/0x50
   drm_vblank_disable_and_save+0xc4/0x128
   vblank_disable_fn+0x74/0xb0
   call_timer_fn+0x38/0x228
   ...
  Kernel panic - not syncing: stack-protector: Kernel stack is corrupted in: __schedule+0xf94/0xfd8

The vblank hooks run in atomic context: vblank_disable_fn() is a timer,
and enable_vblank() is called with the vblank spinlock held. But
clk_prepare() and clk_unprepare() take the prepare mutex. It only
sleeps when another driver holds that mutex, so it shows up at boot.
Out of 4 boots, one hung at 18 s and one panicked at 19 s.

Preparing the clock once at bind, and using only clk_enable() and
clk_disable() in the hooks, fixes it here (test only, not a patch):

diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
index da685975a333..58ee74499686 100644
--- a/drivers/gpu/drm/meson/meson_drv.c
+++ b/drivers/gpu/drm/meson/meson_drv.c
@@ -276,6 +276,11 @@ static int meson_drm_get_clks(struct device *dev,
 	return 0;
 }
 
+static void meson_drm_unprepare_clk(void *data)
+{
+	clk_unprepare(data);
+}
+
 static int meson_drv_bind_master(struct device *dev, bool has_components)
 {
 	struct platform_device *pdev = to_platform_device(dev);
@@ -343,6 +348,15 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
 	if (ret)
 		goto free_drm;
 
+	ret = clk_prepare(priv->clks[MESON_CLK_VPU_INTR].clk);
+	if (ret)
+		goto free_drm;
+
+	ret = devm_add_action_or_reset(dev, meson_drm_unprepare_clk,
+				       priv->clks[MESON_CLK_VPU_INTR].clk);
+	if (ret)
+		goto free_drm;
+
 	priv->canvas = meson_canvas_get(dev);
 	if (IS_ERR(priv->canvas)) {
 		ret = PTR_ERR(priv->canvas);
diff --git a/drivers/gpu/drm/meson/meson_venc.c b/drivers/gpu/drm/meson/meson_venc.c
index d090ad30fe0e..cdb5f8f3491f 100644
--- a/drivers/gpu/drm/meson/meson_venc.c
+++ b/drivers/gpu/drm/meson/meson_venc.c
@@ -1963,7 +1963,7 @@ int meson_venc_enable_vsync(struct meson_drm *priv)
 	if (priv->venc.vsync_clk_enabled)
 		return 0;
 
-	ret = clk_prepare_enable(priv->clks[MESON_CLK_VPU_INTR].clk);
+	ret = clk_enable(priv->clks[MESON_CLK_VPU_INTR].clk);
 	if (ret) {
 		writel_relaxed(0, priv->io_base + _REG(VENC_INTCTRL));
 		dev_err(priv->dev, "failed to enable VPU interrupt clock: %pe\n",
@@ -1979,7 +1979,7 @@ int meson_venc_enable_vsync(struct meson_drm *priv)
 void meson_venc_disable_vsync(struct meson_drm *priv)
 {
 	if (priv->venc.vsync_clk_enabled) {
-		clk_disable_unprepare(priv->clks[MESON_CLK_VPU_INTR].clk);
+		clk_disable(priv->clks[MESON_CLK_VPU_INTR].clk);
 		priv->venc.vsync_clk_enabled = false;
 	}
 	writel_relaxed(0, priv->io_base + _REG(VENC_INTCTRL));

With this change and CONFIG_DEBUG_ATOMIC_SLEEP, 7 boots with the
desktop were clean.

The rest works on G12B. At boot the driver sets the preferred EDID
mode, 1920x1080@60 (154.19 MHz). Then I went through all EDID modes
with xrandr, and the picture was good in each one. The three modes
marked with * were added by hand and checked on the clocks only. For
each mode, clk_summary, meson-clk-msr and the mode pixel clock agree:

  1920x1080@60     DMT     154.19 MHz
  1920x1080@60     VIC 16  148.5 MHz *
  1920x1080@50     VIC 31  148.5 MHz
  1600x900@60      DMT     108 MHz
  1366x768@60      DMT     85.5 MHz
  1280x720@60      VIC 4   74.25 MHz
  1280x720@59.94   VIC 4   74.176 MHz (DCO 2967.033 MHz, 1000/1001)
  1280x720@50      VIC 19  74.25 MHz
  1024x768@60      DMT     65 MHz
  800x600@60       DMT     40 MHz
  800x600@56       DMT     36 MHz *
  848x480@60       DMT     33.75 MHz *
  720x480@59.94    VIC 2   27 MHz

A boot with an old DT without the VPU clocks also works: the driver
warns once and takes the clocks from the clock controller.

One more thing, seen once before the fix and not again: after the
first mode change following the X start, hdmi_tx was left disabled
(enable count 0, hdmi_tx_pixel 0 Hz in meson-clk-msr). The next change
then warned "hdmi_tx already disabled" from meson_vclk_disable(). It may
come from the bug above. Note that meson_vclk_set() ignores the return
value of clk_prepare_enable(), so a failed enable there would look the
same.

Thanks,
Lucas

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
