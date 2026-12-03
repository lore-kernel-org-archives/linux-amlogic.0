Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288C2606A322
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 21:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zbt8vji+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=GOvIqIDE;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o2LhaixS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5evlYrJY7KWwkrJeeEvo+NDLMfnqrAxuOtLxmYjs/MM=; b=zbt8vji+dTEhAV0mlAxWxD4SgA
	/0vZuu7zcQo/SEsTjV2yZATxWxsDFwjhDoyXIcHa19cNlUlJLAji9ZWM0SxFar+mVPfYdRTkxFUIH
	h/6uhEn79YUAXmeBAdu9jDaeHwxzGV1rYlE7UiFpxIQ6GeX9aqnFre7mWcXj1qHF3QGHDm84sxKJC
	QwP26ilMRL52qtRnFrX18qQ1cwpox8xzZrS0BCovzY4VTQ2Brjqf5b+QtKLB0Qo6Pu+/WUZYLL91x
	IlsUmmXKldAGPFQcXC4i0URTHLztcehBv9WjhGfW2CStOx7/N5PCvbjaIQczXit29gVw02Hikmr+Y
	KXSm0Twg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCYz-0000000FpAP-09IU;
	Thu, 03 Dec 2026 19:33:53 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCYy-0000000Fp9R-0goP
	for linux-amlogic@bombadil.infradead.org;
	Thu, 03 Dec 2026 19:33:52 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:References:Cc:To:Subject:Reply-To:From:MIME-Version:Date:
	Message-ID:Sender:Content-ID:Content-Description;
	bh=Vzfu/VRIdYjbEkba4Yi2ZMjyG5Fu/bNn2e3mJ/LW4QM=; b=GOvIqIDESQOXOkLsuqntJFabFO
	GLq0/DYQsOUZ1U/lyAAWX3+aAxHdGIksUN4YQOJupmYaW/3bnDGxP6sNfRijhINB2VG8WfBD2dfhw
	En61JIEvbh6EmEiN39dCzko8O0iQBXTDdEIrO107Z7opCqnnVvs9ZLtdRLRivF0EM2dgDJ6bSvCVV
	2qITX80QUMZ6lGJPPH6l16T7s2ZYYkTNagM/X/1R9Iaht8GBe+awNm0WAlxK1Q9uAdCStOI1HeusP
	1/xOw+yQyJORn377s/ozuzpDoynKe+oNO6ZYUl/EO3XRmSW+Q3BFXIUzttcUXDie/Q+xX+w/iBXPE
	uZhyFuMw==;
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCYt-0000000Dcc0-2w9J
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:33:50 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-492f0a1b685so189662f8f.0
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 11:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326426; x=1796931226; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vzfu/VRIdYjbEkba4Yi2ZMjyG5Fu/bNn2e3mJ/LW4QM=;
        b=o2LhaixS6Sz6uXK8J+KddQ3c7FMXKytg9v+YOG/NSx+Dlz0BrZhqHokYYnr56GmanL
         j/01rmQiS6Rs5QXPJpvNTYujyaAsHZe1EufIaZrJTNsw7g0mr3pRS01mW0rd6POfxJ8u
         ZcUO5FNtHzBqxE3XhVQyEtmJLEcB5tknyc8zHgiz6mOe5FG9gLsqIQpvXhK9CjN1fD4k
         X9yOKH5K637zwqOjx9/bdgJV+MjZn9VivgHfXdutuErRNzBFCqrA3KdQj27YQNLHHxw0
         yJArP0vy8aQx0OOBY9DHShBYUVkjm/3Qoiy9paJtNFAE9AeCxG9JBQYhEMeRrNefN5O9
         7s8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326426; x=1796931226;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vzfu/VRIdYjbEkba4Yi2ZMjyG5Fu/bNn2e3mJ/LW4QM=;
        b=Lyz3piu8dmCTZDMF+K3ySnuo68zfg3yX777JlPFPh2I9bhvf6Ql5SaIbnVm0B1fx1C
         9L4sn14DxjwbahvKDzBpfW73PMRVgqcSVqLm+LCfmb60s0An/Li5CCtZwme3LJxTdf+X
         ijFfWP4JqVSZnblyr4gcbukikh+PNtBhc83QNOdSqiM499jcP4Fp7QxHpQV1P0HihCTe
         huG3ZneKAKaOYhSFmhgkXCKis+Ttjj5tGO3D7v8QPi43tzbTNIx1OABrVEKzX7RLZsox
         yvkbS+PekvrXL9FVyTeqNxbLSCnE1lU3M7nszEuOLBtCwhNDyA4wSx/7xzBLwuEj3P8o
         3hVw==
X-Forwarded-Encrypted: i=1; AL+hErFHaAE9Wmyaf/cUDShKmRuSWRY1bbWp88bGMydA7zi2DctjYykpeWtFkv/fMIml14e/5FU4ytqD5X1/FqeT@lists.infradead.org
X-Gm-Message-State: APuU4Z+UAy6HkBdQ9q+h3zwuzq/mzgt+tHBGVmYaXsWumfUEJ5zj4MeP
	HInaJjmXcZ36CPigd3jwKEiJ4B3jq9SUcc+S8cL47sHBkTFWe798kcpigVWQBm5ZJFE=
X-Gm-Gg: AZFdTZeGwCU3xFgOb1otBfbFXqhPSOFnAl36zCQjv6g9KSFYrqzSLS3aE7NXa0lrQdP
	lfBnoH5skhk9n0RVShtJRm07tIQQJTVDo5SEx46ggp0l+WleGVK6COD5K3nuHTjX+RDcf05AzHZ
	obmtr4Dk3E0c4hHVt3qqC3LT3/soZUSOvBSNqlkbMTEs4SH4kCr/WiycOvQy1xZOYTjaIeoX/u9
	q9XoKPRdIqFgX3IHaFeZEY4LW9FZZxZTGCdoveHk7q4tOP1l2crrj8I2WRY6A+dQ+vv6sXtXlY/
	2A7yb1dv2ACC7gQt+tor12P9MfJXyprYyuASslPamOJBKyBrCzcUhi+PX8WWIJ2HkvajJnxy/xr
	0nJbw0UgBCji8+UJsJ86hBBx2fKfV44PZOIbYtu5EOTnsuY063dAZmTphA4TwgbKj0tjPoR7gZa
	NBkxBh+WqWj9oURt0PYtayvFpIsv9rSDc0N81n1FRXn8baqMN9JTIjlzGRrZ5XWccEO3sm7aZHH
	ngvGEL5WhFZ+QxYPFoeqjKTgrNG3G/bSxBT66USFDzEIS6GzzTjHkZ2hD85fLe3s/aFZ79SSkQG
	KI8qfbhPZvtf3dGZTUk9HevmHJ+LqyEjNbzfz0K6khibAvsA1aOaYFXYBnu71RKOm+SmD2JjHEa
	JDNDWKzUsB2KMv6xjDW9YXYtOzwmE
X-Received: by 2002:a05:6000:2b93:b0:490:9fe2:6a39 with SMTP id ffacd0b85a97d-4abb1baac17mr64799723f8f.20.1796326425862;
        Thu, 03 Dec 2026 11:33:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm1056637f8f.22.2026.12.03.11.33.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:33:45 -0800 (PST)
Message-ID: <cf2afeb2-63ed-4336-9183-60fd33715cf3@linaro.org>
Date: Thu, 3 Dec 2026 20:33:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 8/9] drm/meson: clear pending primary updates while
 disabled
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
 <20261203-meson-g12a-osd2-v2-8-8a4a57d32e20@baylibre.com>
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
In-Reply-To: <20261203-meson-g12a-osd2-v2-8-8a4a57d32e20@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_193347_864551_CE4EBD46 
X-CRM114-Status: GOOD (  13.19  )
X-Spam-Score: -0.2 (/)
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
> A flush with the primary plane disabled leaves its commit flag set.
> When the plane is enabled again, an IRQ can consume its new register
> cache before atomic_flush publishes the update.
> 
> Clear the pending flag at each vsync after handling OSD1, including
> when the plane is disabled.
> 
> Fixes: cc0c43a0450c ("drm/meson: Use crtc_state for hdisplay and fix atomic flush/enable sync for vsync commit")
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_crtc.c | 3 +--
>   1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_crtc.c b/drivers/gpu/drm/meson/meson_crtc.c
> index 70acb034b812..19412d0d7432 100644
> --- a/drivers/gpu/drm/meson/meson_crtc.c
> +++ b/drivers/gpu/drm/meson/meson_crtc.c
> @@ -400,9 +400,8 @@ void meson_crtc_irq(struct meson_drm *priv)
>   			priv->afbcd.ops->enable(priv);
>   			meson_crtc->vsync_forced = true;
>   		}
> -
> -		priv->viu.osd[0].commit = false;
>   	}
> +	priv->viu.osd[0].commit = false;
>   
>   	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
>   
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
