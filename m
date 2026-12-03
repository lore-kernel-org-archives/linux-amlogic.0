Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA4B606A322
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 21:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BX5iSoFI;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mrFbNPVB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XBRm+vKRS8jhPLd1UDdXZv2BGPyBjwb06Z0TdTiWd+M=; b=BX5iSoFIEWo+Dc4wAxN+7OQTM7
	kdbxKXEnN2yPrVefvdB6yG3ghe7eg1WQQSLtIOR5lgN57lVD+qhLo/t12yGzCF+ytOA8CPBqc+uoN
	jnMVHOAQUGel6TFg0Nn8GoGpnp5AKTO5roEHQZKyEZumDN4KDH6Ih+xg4trJrCH3NPXdqGcL7avT6
	1cBIjPoCYZvZrbN2Df/bciW0PBwwYb1f5yYnRhgMJrK6RF/cSzRMn5mAAcs0pEHwJgGibIFu00lQZ
	zh6+cNPBLJa7jobzcCOiKLN8bAHO2gjS+OZa3gq7VtusDw4VIGQ0kvFbp0OYfi7pfx7XTWFl3iDMF
	CjXw22tQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCYP-0000000Fovy-3eIT;
	Thu, 03 Dec 2026 19:33:19 +0000
Received: from mail-wm1-f49.google.com ([209.85.128.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCYL-0000000Fotd-3rsS
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:33:16 +0000
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so1095365e9.0
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 11:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326392; x=1796931192; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PfqUUPtLhg0k46/7SE+N0AwwpuWtoAPq84i3wHsbyBc=;
        b=mrFbNPVBa+WugHGVwYR6GzUHiFyZg4/EQLgBEqY4HRHK8dNKFkH/kOqgJn/EhYr772
         eZ+eBrwX0DWEXQUAXQo4401DhbhqvMrBTpY73Hc7+KhHj07kARoQuLiPTLa7KC61en9X
         oFDYnjEJYV64LLM5G+uXKVBSa8IDCUlMZyyOt3z6vwbKjScDlzC+PIc5xbG6DIFyQ88J
         BtFBwbrTRpjxd7C9XhJ0KdmJp4/w3wMqancNVp33I1K+XJeKlfyEQ6ZvLSVc/TowSXLY
         4TxphVaz1JFe16aoVmXWGnkW/iqYCZYiK0lGYGKhQ1sHLwaRZwcPA2O9Q+xU43LI+Tmu
         fSOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326392; x=1796931192;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PfqUUPtLhg0k46/7SE+N0AwwpuWtoAPq84i3wHsbyBc=;
        b=Nvv8PKJvUKSdg2focMr8L+v8+nA8bSAjdyoK3TeHAjDcvMED0ri90ssf856Ln9MCqV
         6p40NhD3oGM3BalbbxX4UT9lsbZE6MRBaeFl35ivwV2WhA7oPktPDxzRBPGIkXQKnYhY
         fxAUu42dckctitPfA4L37nwrCJu905afYo5Wh5/NZUkzwzlOJDA3JBE2NXffXZ9wTCos
         wBLSbdiNy8YGeKvidkMZMTcLo2wgq8vK7i4zT+7NLpu/YV1/ol1OQTPL8eGu0tTrrN6T
         /eSaF4T9WXANX0VPZ12KKetVKCp8ci10zlmuuSAfTTwNzC78rBnuMdd4+/qalOPnaeNb
         oJHg==
X-Forwarded-Encrypted: i=1; AL+hErFggFLziDL1LwKfO3dVlpNbxuLGJUBsTGr2aqrJ2o5L2N+U1kTg04nEQ4cICPLUh++1Olpu98I2muAI4/Jz@lists.infradead.org
X-Gm-Message-State: APuU4Z+G4jD0QzQg7t4TplFPH/ztqka+UiPf4cQSaFXfdcsg3CUGlQyv
	E4kbkjrpYnP3XF4A7jzZ0uYek+uElH4mbG67xKeGWuFiO+XjI3FsX+e5k1LVbmdp4CQ=
X-Gm-Gg: AZFdTZfKrNSIVv4RNNob5uiD/vVxKQbPkmSBLvmupU5EMFsD/DirqMPg4IgMhmMVdf8
	AY94o/1NLNoyX3OVK8+GuPsnKZrA2k3bgCOK9xHlosLC94D6OF1rrWZ+5+qoxwAjSeJRqd4TMcs
	hGjiZLuohSUHhckYx9TcAhizqUloqgGKYKy24yWqT7LhlyxwcfbtZAGsf+zyePhl/wJjItMd/+p
	UM8zuM2xNGplp5b92+ZGoUTSnVDVewRwlvvaevc+Hz89vZozeDp+6btnNd81qG1NRLFR1SOYOsK
	Oq+gWhcSstX29p81/2+iEUW1+8v0teeCd/3Ah5L9a7B4XfsioPj46OM7LmYFfpvFqxwO9vthfG+
	CEH4FFS1xGjHhEIl2VtqsK0/vc2LiaudwS/7gmJB01cweT9VkPmen9NSXuqsuyeizpWx2o5eDII
	MBPITEYE4K1vhC+eUjxmuzgv7tQcZO5wLRn7Px3L1YP/9IuhkRCyTeu3Ut7KKLyNeaqeVAjTUfi
	p2xaJCOeAws6faAV0chpms1EchzhXJtfySIB8HmiK3DXYKLoi7sOvelwb5eNnYKBA69rF/n8GTb
	fj+GoRfir0VS9UthRsmdGmMD5iqafLE3N4jNIr8itwR3L/HVQ1diQjPaQkhHoJtblRnx1EtouuR
	QDnXVAzG2CgNwP+cDB7hBq/Ng05tY1BQ=
X-Received: by 2002:a05:600c:1389:b0:4af:83ad:8f70 with SMTP id 5b1f17b1804b1-4bb88924f66mr880809905e9.35.1796326391422;
        Thu, 03 Dec 2026 11:33:11 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm1271531f8f.9.2026.12.03.11.33.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:33:11 -0800 (PST)
Message-ID: <4838252c-e270-4528-8c21-ff400639679f@linaro.org>
Date: Thu, 3 Dec 2026 20:33:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 6/9] drm/meson: select RGB plane registers by OSD index
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
 <20261203-meson-g12a-osd2-v2-6-8a4a57d32e20@baylibre.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261203-meson-g12a-osd2-v2-6-8a4a57d32e20@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_113314_946567_16337C05 
X-CRM114-Status: GOOD (  23.87  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 20:21, Guillaume La Roque wrote:
> Pass the OSD index through plane creation and use it to select the scanout
> cache, canvas and control registers. Move the common register writes to
> meson_crtc_flush_osd() so OSD2 can reuse them.
> 
> Keep OSD1 as the only registered RGB plane and preserve its AFBC test and
> hardware programming order.
> 
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_crtc.c  | 33 +++++++++++++++++++--------------
>   drivers/gpu/drm/meson/meson_drv.c   |  2 +-
>   drivers/gpu/drm/meson/meson_plane.c | 25 ++++++++++++++++---------
>   drivers/gpu/drm/meson/meson_plane.h |  2 +-
>   4 files changed, 37 insertions(+), 25 deletions(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
> index 27a10508c56e..71efaa58c183 100644
> --- a/drivers/gpu/drm/meson/meson_crtc.c
> +++ b/drivers/gpu/drm/meson/meson_crtc.c
> @@ -145,6 +145,24 @@ static void meson_crtc_atomic_enable(struct drm_crtc *crtc,
>   	drm_crtc_vblank_on(crtc);
>   }
>   
> +static void meson_crtc_flush_osd(struct meson_drm *priv, unsigned int index)
> +{
> +	struct meson_osd_state *osd = &priv->viu.osd[index];
> +	u32 ctrl_stat = index ? VIU_OSD2_CTRL_STAT : VIU_OSD1_CTRL_STAT;
> +	u32 ctrl_stat2 = index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2;
> +	u32 blk0_cfg = index ? VIU_OSD2_BLK0_CFG_W0 : VIU_OSD1_BLK0_CFG_W0;
> +	u32 blk0_cfg4 = index ? VIU_OSD2_BLK0_CFG_W4 : VIU_OSD1_BLK0_CFG_W4;
> +	unsigned int i;
> +
> +	writel_relaxed(osd->ctrl_stat, priv->io_base + _REG(ctrl_stat));
> +	writel_relaxed(osd->ctrl_stat2, priv->io_base + _REG(ctrl_stat2));
> +	for (i = 0; i < 4; i++)
> +		writel_relaxed(osd->blk0_cfg[i],
> +			       priv->io_base + _REG(blk0_cfg + i));
> +
> +	writel_relaxed(osd->blk0_cfg[4], priv->io_base + _REG(blk0_cfg4));
> +}
> +
>   static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
>   					   struct drm_atomic_commit *state)
>   {
> @@ -317,20 +335,7 @@ void meson_crtc_irq(struct meson_drm *priv)
>   
>   	/* Update the OSD registers */
>   	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
> -		writel_relaxed(priv->viu.osd[0].ctrl_stat,
> -			       priv->io_base + _REG(VIU_OSD1_CTRL_STAT));
> -		writel_relaxed(priv->viu.osd[0].ctrl_stat2,
> -			       priv->io_base + _REG(VIU_OSD1_CTRL_STAT2));
> -		writel_relaxed(priv->viu.osd[0].blk0_cfg[0],
> -			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W0));
> -		writel_relaxed(priv->viu.osd[0].blk0_cfg[1],
> -			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W1));
> -		writel_relaxed(priv->viu.osd[0].blk0_cfg[2],
> -			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W2));
> -		writel_relaxed(priv->viu.osd[0].blk0_cfg[3],
> -			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W3));
> -		writel_relaxed(priv->viu.osd[0].blk0_cfg[4],
> -			       priv->io_base + _REG(VIU_OSD1_BLK0_CFG_W4));
> +		meson_crtc_flush_osd(priv, 0);
>   
>   		if (priv->viu.osd1_afbcd) {
>   			if (meson_crtc->enable_osd1_afbc)
> diff --git a/drivers/gpu/drm/meson/meson_drv.c b/drivers/gpu/drm/meson/meson_drv.c
> index 94d100d8963c..1a3215bf239c 100644
> --- a/drivers/gpu/drm/meson/meson_drv.c
> +++ b/drivers/gpu/drm/meson/meson_drv.c
> @@ -328,7 +328,7 @@ static int meson_drv_bind_master(struct device *dev, bool has_components)
>   			goto exit_afbcd;
>   	}
>   
> -	ret = meson_plane_create(priv);
> +	ret = meson_plane_create(priv, 0);
>   	if (ret)
>   		goto exit_afbcd;
>   
> diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
> index 1c65aedd3926..4d8580263d36 100644
> --- a/drivers/gpu/drm/meson/meson_plane.c
> +++ b/drivers/gpu/drm/meson/meson_plane.c
> @@ -66,6 +66,7 @@
>   struct meson_plane {
>   	struct drm_plane base;
>   	struct meson_drm *priv;
> +	unsigned int index;
>   	bool enabled;
>   };
>   #define to_meson_plane(x) container_of(x, struct meson_plane, base)
> @@ -251,11 +252,11 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   									   plane);
>   	struct drm_rect dest = drm_plane_state_dest(new_state);
>   	struct meson_drm *priv = meson_plane->priv;
> -	struct meson_osd_state *osd = &priv->viu.osd[0];
>   	struct drm_framebuffer *fb = new_state->fb;
>   	struct drm_gem_dma_object *gem;
>   	unsigned long flags;
> -	u8 canvas_id_osd1;
> +	unsigned int index = meson_plane->index;
> +	struct meson_osd_state *osd = &priv->viu.osd[index];
>   
>   	/*
>   	 * Update Coordinates
> @@ -279,12 +280,10 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   				   OSD_BLK0_ENABLE;
>   
>   	osd->ctrl_stat2 = readl(priv->io_base +
> -					  _REG(VIU_OSD1_CTRL_STAT2));
> -
> -	canvas_id_osd1 = priv->canvas_id_osd[0];
> +					  _REG(index ? VIU_OSD2_CTRL_STAT2 : VIU_OSD1_CTRL_STAT2));
>   
>   	/* Set up BLK0 to point to the right canvas */
> -	osd->blk0_cfg[0] = canvas_id_osd1 << OSD_CANVAS_SEL;
> +	osd->blk0_cfg[0] = priv->canvas_id_osd[index] << OSD_CANVAS_SEL;
>   
>   	if (priv->viu.osd1_afbcd) {
>   		if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
> @@ -429,7 +428,7 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
>   				    priv->io_base + _REG(VPP_MISC));
>   
>   	meson_plane->enabled = false;
> -	priv->viu.osd[0].enabled = false;
> +	priv->viu.osd[meson_plane->index].enabled = false;
>   }
>   
>   static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
> @@ -542,7 +541,14 @@ static const uint64_t format_modifiers_default[] = {
>   	DRM_FORMAT_MOD_INVALID,
>   };
>   
> -int meson_plane_create(struct meson_drm *priv)
> +/**
> + * meson_plane_create - Register an RGB plane
> + * @priv: Meson DRM device
> + * @index: Zero-based OSD index
> + *
> + * Return: 0 on success or a negative error code.
> + */
> +int meson_plane_create(struct meson_drm *priv, unsigned int index)
>   {
>   	struct meson_plane *meson_plane;
>   	struct drm_plane *plane;
> @@ -554,6 +560,7 @@ int meson_plane_create(struct meson_drm *priv)
>   		return -ENOMEM;
>   
>   	meson_plane->priv = priv;
> +	meson_plane->index = index;
>   	plane = &meson_plane->base;
>   
>   	if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXM))
> @@ -575,7 +582,7 @@ int meson_plane_create(struct meson_drm *priv)
>   	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
>   
>   	/* For now, OSD Primary plane is always on the front */
> -	ret = drm_plane_create_zpos_immutable_property(plane, 1);
> +	ret = drm_plane_create_zpos_immutable_property(plane, index + 1);
>   	if (ret) {
>   		drm_plane_cleanup(plane);
>   		return ret;
> diff --git a/drivers/gpu/drm/meson/meson_plane.h b/drivers/gpu/drm/meson/meson_plane.h
> index 1460e182cd22..6e891d54bb63 100644
> --- a/drivers/gpu/drm/meson/meson_plane.h
> +++ b/drivers/gpu/drm/meson/meson_plane.h
> @@ -13,6 +13,6 @@
>   
>   #include "meson_drv.h"
>   
> -int meson_plane_create(struct meson_drm *priv);
> +int meson_plane_create(struct meson_drm *priv, unsigned int index);
>   
>   #endif /* __MESON_PLANE_H */
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
