Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 069CE606A322
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 19:32:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F18KWclk;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TZTDvSec
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2JSem27P6Lk2sCuX40ECBl41pZbBP1PYnVXvCi5OISk=; b=F18KWclk9DbZnlCc6IiQxRI9x/
	f+oQmwEUBPw1Y0SlpdI05czy+2ydqyZSZCo6unkqEWBVTc8nEHOhN0Keb3Fc8R0qHoBmhw71HUBS/
	Bhav72csVtB0NfXYBvq0uYEPuCVim6yuI9U0Qup3ep0wUhK1Xe3yiJYq+MlE1TojwQJff9J6sc/bd
	qwz2ig7C3HUm5KEjScO5pYW4pJCSLh4VbOKbrhyYlZCK6B5TiWzPpvWbw5k/zmdOKm1K8F50RVMMS
	jkXYjyLmJaGIb606U6aOX078OhK3HXNaKtuuZc/NzVT5zM+HgFuUPYbJkkjEYq7UTLCA5wDF+JJuG
	xZZsOsQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCX5-0000000FoVG-006R;
	Thu, 03 Dec 2026 19:31:55 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCX2-0000000FoUW-1KJR
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:31:53 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so1406915e9.1
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 11:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326310; x=1796931110; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sH383W4Shbud6xvOmoiKQJyYBZhylJGzwQWAHnGkbQY=;
        b=TZTDvSecP+VFMAMTrOe3CzzUaTpbVgvK6+WlRASqDdCLyo+JvAkw2q/weA1VjFDvH/
         H58YeOVUj/kvBkYxvttqvdUMtQKqH2SPLWI3O/Ec60hOex1tUi8vxVoGJvfRzw5WOnIc
         58DafOiSbT5B0v7ix8pnM3onJjADl2f6fxXvyNpqVjJGf1IrEBXyGlOgo0RuNMBelCG1
         tONTnV5TUDZ+3NwfeCeX3mxLBXyny3sGwA3jOHGVpaarazAFuNbjORcJBdTXSM51/jq0
         ui9gw0cNHl3PRHzyDLc8C4OCGhnXb8Qdts4Pp0T0uNQe9KsvAOQGd2njRoRKxc7IcSSu
         WAEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326310; x=1796931110;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sH383W4Shbud6xvOmoiKQJyYBZhylJGzwQWAHnGkbQY=;
        b=spOUEL+JVldcSondqQ2kLhmro8E54goTovs73pAbcW7bmBP66vOOfZd24oH/2IcjgW
         t/iq6Wt7W8rW6pBsq/MufzPJfQ+m1Ru25HcQHAv0tyPBAb5LXWTOK8HrcerhGpjuAVWB
         OheSLogwnMey2ZexMlXM8bxuV0WK1q2TsTvxPx+kNS0MSdk1unB0eYM9fitBn4tvAeBK
         u8vNVwbsbbclNnzhsiZqzq6GjCRkJtg5fHvz0CpsOUHIN0sDAXZZeTBb7M999Ro/nRfT
         yENZ5uHEeyOpuEtDXjKpBAZMKJ072j2Z6YlNVpNs92S9SY4bFa9pOpIZ0gE6wjvXkq0Z
         ttcw==
X-Forwarded-Encrypted: i=1; AL+hErGD7p0y/mHryhJqpTPa0a7VejBZDoLeGT5olsvxRSt38pel8mqKDw7yg6lbX4Vq2Dr+zqxoh7XJPsaeSyVQ@lists.infradead.org
X-Gm-Message-State: APuU4Z/GjJdc/hc68mudihZ2zDMBwcIWfIQZKuqVGS5p4waUowl6NtGc
	V1G0GTvgiX4GflBzUOtlZnVcbe7ptZwTTSTrcyGQ05l0F/AmshIHmTCvmtFXpX7ghrc=
X-Gm-Gg: AZFdTZcycB0YOThfLQjjxDX6ZeFgtrurpXhmycqsNT4yUWsg9vbTm2CeP3sjC96tqkt
	EO6UUTHzbqiUZL131spLJOqA0N0EXosK7m/RK9CasEBbCPexaRlIKLoqYKN/kIF3Rt7dIeI+KK0
	NlEX7ilM4qwEJGLbe5xrBa7+Okpzt6fwUUYSqQOELhSsgQxPMSwJPixWIlNxf6cyQdqaRDVPXpA
	0z9LqhZ1q2TNHT2ymhTnbkLeUhEEvALl9mnuEY7dJTcJzu2gQkgr1r5eeqNThrveYocjuTXPOXH
	hC0iukwioRYvB43HaQXYl6kPU5ymmpm69vGK/BIJqIBFW135mQ8yK/N8NvClQjkyY3pVfzSeJBr
	SHsky/S6DV6Sv9e4VdiOWAx0EA3+ZQDUg5PwgHjTGfeBb6kehQjKGLkva+hqUE4qIFP40zZdJHS
	q046maDWx3K3ifk3zkhW0/r7v5wCFgvMNaNw5/wtSouOPIE8Wck6hcqnc5RomiS7a1zOjVYHM43
	VdCOMKOslbo5FXyETIs0FmZnAibsPQtgzWWQ29hvQipZZIozWLYJkcnd+uriOIVZKfjxpXpvKW5
	b7bMMh8Id9VRmmXaIJGXiNmPIRjHhamEBKoXnhMeQzRHIMsisz9IZNYsPwuyygb3GIGHoDfizEe
	ffgS1Ecw=
X-Received: by 2002:a05:600c:46d3:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bb88812200mr956012055e9.17.1796326310205;
        Thu, 03 Dec 2026 11:31:50 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm102022195e9.13.2026.12.03.11.31.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:31:49 -0800 (PST)
Message-ID: <adbb15db-23fa-41e6-bbe6-3080b435363a@linaro.org>
Date: Thu, 3 Dec 2026 20:31:49 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 1/9] drm/meson: honor framebuffer offsets for the
 primary plane
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
 <20261203-meson-g12a-osd2-v2-1-8a4a57d32e20@baylibre.com>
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
In-Reply-To: <20261203-meson-g12a-osd2-v2-1-8a4a57d32e20@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_113152_637575_A7334815 
X-CRM114-Status: GOOD (  13.12  )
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
> The canvas and AFBC decoder use the GEM object address directly. Include
> the framebuffer plane offset so scanout starts at the requested offset
> within the object.
> 
> Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_plane.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
> index 76eb8b80ad8a..639234d2f9d4 100644
> --- a/drivers/gpu/drm/meson/meson_plane.c
> +++ b/drivers/gpu/drm/meson/meson_plane.c
> @@ -368,7 +368,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
>   	/* Update Canvas with buffer address */
>   	gem = drm_fb_dma_get_gem_obj(fb, 0);
>   
> -	priv->viu.osd1_addr = gem->dma_addr;
> +	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
>   	priv->viu.osd1_stride = fb->pitches[0];
>   	priv->viu.osd1_height = fb->height;
>   	priv->viu.osd1_width = fb->width;
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
