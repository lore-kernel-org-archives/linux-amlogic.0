Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830D5606A335
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 20:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W613JBPq;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DFptfG3f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=62UJfwnH21DNjybIT/n1tewI3O3xR2lqJlfUQk/cTdI=; b=W613JBPqvHdFKQadj02DQSRb0M
	U8ZFM+Jn20zIGcOIQSYnIWWfEGpaAhrHodjZMP+ZeCbWNqNM4jDX0bE+xIHvZd7eYXG3LCLfg3DdC
	HVrnroBqcdZ2u8VFA9l3MBGTSaW8jOH8eBncsZF5Vg8fF9zEXAfUdxean5+uXTLgOKQkxm+MuNR9T
	NtlKZnjJabElx+3ppSeECU8R3WNCfuaX3veGAtFCZlzdok8hP34z1nyBIml/YfgQSFGr7gO/DMAuf
	mEjwDwocGb0lrPCSo/1PgzjfyNqP7jHZwrRYFdfs9yjXr45nq5tsTGpm6ph+79ad4IKQkoMaHbDte
	yVsHhmYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCYj-0000000Fp3r-1xbm;
	Thu, 03 Dec 2026 19:33:43 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCYe-0000000Fp1N-0DoL
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:33:35 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso151014f8f.3
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 11:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326410; x=1796931210; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4n49K1U3TFJPrE4vrh2twLhBtj7Fg1cB4NCLWrpNVgU=;
        b=DFptfG3fkcacFYjYpIkfhBEv1PSYO26+HiPhqxYEMQD9nTzpFGMXQoGmRHEbkTplxH
         ut9Nxu3kdPtIEMQcWB2I+35GpSyLCqqJCS/FMk+SQhCgeS3IcBCa51R7kyUCXmtIVl1c
         MFfAjZMWPstnNRLVHnSoeMjlJKzN/uLoeSjdM5fIvS4C0hXGL9FoxEYMgMTZmdHclSvT
         ubkajv2qsJ8iiYN4utqawvsdYST/qA8AKlidORa7zj9a4gztdbb7IHmfM/eKqNlNWwue
         bG52fvGOaRCZSRlKGqQ1oBM9TgLmKrBKH10VjugWG56aeyqAwxMc+c6wG6fvvrEqjTZ0
         wyUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326410; x=1796931210;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4n49K1U3TFJPrE4vrh2twLhBtj7Fg1cB4NCLWrpNVgU=;
        b=UwvJ54wS3G+5r4pl3IBjts0cuN3mhwKUIefELM3fsmHGhT9iU17TOgC9l+WlwrDHYQ
         9WNCYRuZqzwvvl2Xas+OmjAhVK5AfAnSZgMDoFMg45bSjq/IHbWhlpnM6zQNXZI0ms5I
         qfn8EfaD6eFXU326pwg6vbxyRp4HR40sHaWa9UUuJnnTRzfZPQwIrGS6hYhcpECS6v/q
         TCYZQchEyLP3irmIUMtN8MvaAtnmHpN/UGBTeMy9YYyuW3Dwzrftk6QlFsdWUWBTLRGh
         bHx9zumvFExyGFmXX9jt+i8yN7OzcAu+pQq6z47p3IL2mOdfopueH2wDKzQjgFUWVQhZ
         srTA==
X-Forwarded-Encrypted: i=1; AL+hErEO/NbkPBPBfdeHcRw7WCLGbRxFn3zrL1UHuZKjpn2/Jw1TgFTkUopwGk0r+OKGSCAd11HYg65IP+0yDRVY@lists.infradead.org
X-Gm-Message-State: APuU4Z9rQKPJoI4Ly2XETjVw6XuzMa8xcuP77DpeTv6DnwSSXbFYC+Tt
	ACUJl/4U+RDJUFp0fWzO5NZnvv0KHTwHMzeMCyiqNLb538mWRAkp3w5ZefdIJpXCuQk=
X-Gm-Gg: AZFdTZck0z2ShqQ61eCuNCSt7Cp0t+fp+TPeelaNBmmZ8vELuVdhCFWZBOODUe/w7+T
	rl21XpoJpuqK0pxr3hJYfgZZn6L3LDpaZ0fWwIuxRr45TovrFDB7RHmQcx0nbQG5sUNZCSkgbU4
	EwEgoM7citiLWJzNl4ozojROsxvVN0Z4WiSJWpSLGgrXxQ8xZT9nwRkjFzjuwzPAhRKZMXOsUnJ
	RbJ3EY5fBhGRaTIR2PyOYdUxg72duHZGW17brHHBqKVdX+blLED4cLUvVhTRNf8XhbovcEex3kB
	rWl0o+hspxt6gP4SFutl18wZbbNWJ+VrCleSLG/WY2ZkMk93HS9XY6fYXLZK9weuWj2zRXV2nm3
	grvBT6k3t9xazjtAzcZ+Wwgk5h6uFJN2UU08QxsgRhg1U3nV4LtKWxeDh1DaTT4FkWlHV8H2yx2
	jjsg+1goSU+snMGhKgvaUhYVMRFuhn7/RN2qpT2qWhxboux++BXYPAIODjBnD8PFsdH/whwBlcT
	aafTwPezdjiJP2xEgNJAOTOr6pjyI4EmC0eQ2DwaoCGW+xXeH83sLIz2Umnh8riR/CX4CkV/kBq
	2bgdV/KFI8yJpe9KQgrnp3nMoJfaqSeTi0PHD9Z3jiPthYI07VEMqyEPuVH38rxjPZL+8E2tZHH
	5MDeSsJOP
X-Received: by 2002:a05:6000:29d3:b0:4a5:4367:dc84 with SMTP id ffacd0b85a97d-4abb400bcd6mr57837814f8f.18.1796326409781;
        Thu, 03 Dec 2026 11:33:29 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm892299f8f.34.2026.12.03.11.33.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:33:29 -0800 (PST)
Message-ID: <605cc69b-52e3-42be-8182-20347728ad0f@linaro.org>
Date: Thu, 3 Dec 2026 20:33:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 7/9] drm/meson: serialize OSD state updates with the
 IRQ
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
 <20261203-meson-g12a-osd2-v2-7-8a4a57d32e20@baylibre.com>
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
In-Reply-To: <20261203-meson-g12a-osd2-v2-7-8a4a57d32e20@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_113334_543717_CCF793FE 
X-CRM114-Status: GOOD (  16.68  )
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
> Use event_lock when the IRQ consumes the cached OSD state and when atomic
> flush publishes the commit flags, matching the lock held by plane update.
> 
> Clear the cached enable state under the same lock before disabling the
> primary hardware. This prevents the IRQ from programming it during
> teardown and prepares the shared state handling for a second OSD.
> 
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_crtc.c  | 13 +++++++++++++
>   drivers/gpu/drm/meson/meson_plane.c |  9 ++++++---
>   2 files changed, 19 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
> index 71efaa58c183..70acb034b812 100644
> --- a/drivers/gpu/drm/meson/meson_crtc.c
> +++ b/drivers/gpu/drm/meson/meson_crtc.c
> @@ -168,13 +168,16 @@ static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
>   {
>   	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
>   	struct meson_drm *priv = meson_crtc->priv;
> +	unsigned long flags;
>   
>   	DRM_DEBUG_DRIVER("\n");
>   
>   	drm_crtc_vblank_off(crtc);
>   
> +	spin_lock_irqsave(&priv->drm->event_lock, flags);
>   	priv->viu.osd[0].enabled = false;
>   	priv->viu.osd[0].commit = false;
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>   
>   	priv->viu.vd1_enabled = false;
>   	priv->viu.vd1_commit = false;
> @@ -193,11 +196,13 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
>   {
>   	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
>   	struct meson_drm *priv = meson_crtc->priv;
> +	unsigned long flags;
>   
>   	DRM_DEBUG_DRIVER("\n");
>   
>   	drm_crtc_vblank_off(crtc);
>   
> +	spin_lock_irqsave(&priv->drm->event_lock, flags);
>   	priv->viu.osd[0].enabled = false;
>   	priv->viu.osd[0].commit = false;
>   
> @@ -208,6 +213,7 @@ static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
>   	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
>   			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
>   			    priv->io_base + _REG(VPP_MISC));
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>   
>   	if (crtc->state->event && !crtc->state->active) {
>   		spin_lock_irq(&crtc->dev->event_lock);
> @@ -239,9 +245,12 @@ static void meson_crtc_atomic_flush(struct drm_crtc *crtc,
>   {
>   	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
>   	struct meson_drm *priv = meson_crtc->priv;
> +	unsigned long flags;
>   
> +	spin_lock_irqsave(&priv->drm->event_lock, flags);
>   	priv->viu.osd[0].commit = true;
>   	priv->viu.vd1_commit = true;
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>   }
>   
>   static const struct drm_crtc_helper_funcs meson_crtc_helper_funcs = {
> @@ -333,6 +342,8 @@ void meson_crtc_irq(struct meson_drm *priv)
>   	struct meson_crtc *meson_crtc = to_meson_crtc(priv->crtc);
>   	unsigned long flags;
>   
> +	spin_lock_irqsave(&priv->drm->event_lock, flags);
> +
>   	/* Update the OSD registers */
>   	if (priv->viu.osd[0].enabled && priv->viu.osd[0].commit) {
>   		meson_crtc_flush_osd(priv, 0);
> @@ -393,6 +404,8 @@ void meson_crtc_irq(struct meson_drm *priv)
>   		priv->viu.osd[0].commit = false;
>   	}
>   
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
> +
>   	/* Update the VD1 registers */
>   	if (priv->viu.vd1_enabled && priv->viu.vd1_commit) {
>   
> diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
> index 4d8580263d36..ea198582ebbc 100644
> --- a/drivers/gpu/drm/meson/meson_plane.c
> +++ b/drivers/gpu/drm/meson/meson_plane.c
> @@ -413,6 +413,12 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
>   {
>   	struct meson_plane *meson_plane = to_meson_plane(plane);
>   	struct meson_drm *priv = meson_plane->priv;
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&priv->drm->event_lock, flags);
> +	meson_plane->enabled = false;
> +	priv->viu.osd[meson_plane->index].enabled = false;
> +	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>   
>   	if (priv->afbcd.ops) {
>   		priv->afbcd.ops->reset(priv);
> @@ -426,9 +432,6 @@ static void meson_plane_atomic_disable(struct drm_plane *plane,
>   	else
>   		writel_bits_relaxed(VPP_OSD1_POSTBLEND, 0,
>   				    priv->io_base + _REG(VPP_MISC));
> -
> -	meson_plane->enabled = false;
> -	priv->viu.osd[meson_plane->index].enabled = false;
>   }
>   
>   static const struct drm_plane_helper_funcs meson_plane_helper_funcs = {
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
