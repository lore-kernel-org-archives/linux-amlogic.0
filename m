Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81F73606A33D
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 08:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2YW39dow;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lCENXZP1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KK+O0icIIJEthTdQYTo6QKVuLvquDnH0vFpNf3svtrc=; b=2YW39dow0c3LabQVg0M0BHOdAj
	4/95vebA+DlkW3AOKTHEh3wGVAw1kG2fZL31RuDSzHB+GLabYZq90Ls8H+MoDruhkcJPmzBx6htub
	GPVcUtsBjSRyOdbqhcrzSe6u1dhVkXmSmqYkwaq4TC8GCfFSvQXwaTQOiGiL/XDe5syAPaajlQe8o
	0kdtLQKHBrdKo18jk2bwuvRQKUtOx7IiWzFvk/miha6U1md6jay4NH4r/T9CNeaM9FJCPAEGE6bdp
	0P4piB721OrTZVKnWf293YpF7/z4EgTk7qRcA8MaUMaakEwAvM7o2HSiajjrNgPCURbqZTsoUasyk
	1CEvHfCg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJCG-000000070H2-1WTJ;
	Tue, 01 Dec 2026 08:26:44 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJCC-000000070GE-3jKa
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 08:26:42 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1097416f8f.1
        for <linux-amlogic@lists.infradead.org>; Tue, 01 Dec 2026 00:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796113599; x=1796718399; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ysRKuMElvL7/Gn0HRVCGBigKJq12Q3LCyXs8QCOicnM=;
        b=lCENXZP1g3pNusY7k/q1P6J5SyUYVObWAzFXIGx7phyNCnE4Fs6jS7ddxl8E9YB+pi
         385/QYYe4uXIp3ajkmWfkITqGg5fKxpdHAPf5JogcBwyW1cWSisb7dvl+hnRP1JPuSpu
         3scpuj/RIrGAz1eDL1wn8cWDjoV6LubIQIMj5mn7D+rPYMvwZbjZqofc1wL5m7PMb+pT
         4FT1d0LJjSkLA5JSIqelVD/5sMjNRm2rK0LE7ZwWe6LzTkXxh6yK3OGWpZ9v7RXhl61X
         yuQJTjeKwU5Y7EFxp7eZu+6NpkCVbcez8tk+d9ONTmk62yQBf/2DJRtRKgdDXSSE63DY
         yYYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113599; x=1796718399;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ysRKuMElvL7/Gn0HRVCGBigKJq12Q3LCyXs8QCOicnM=;
        b=dutw3o8VRonxuIqz7qokr1qOuVqkpBZhzalMYxx8NZgT+s95xOQiVyOdsg3jJ2oBrR
         oFCwHy6KrIiPvF36ROZs38OdmXDFR1fIT38mpoYv6Uaxs4ydg2JZdqAot8geMwtwHwT9
         thSzrj31clZSbK9eU4LsfEn68aeas8h359Lbzh/0OUK1qUKg6si5cI5k5BUM0A8/riWx
         lccdUYX1XZywLTlN98a2pCsDJeIWWG91CZ3vyl7WfozoRbDRNgRR5xKGO4B2Hie2NFme
         u/J432oFqzjLIr/vwxd/UxIjt7rwqb95uIcd421g6GzgwWfpy0bQeK7my954PKOFovvm
         47uA==
X-Forwarded-Encrypted: i=1; AL+hErGPvDSxykVBW7Eq9oO7qDvDm49qJf3o7ChjM6CsQa1SMWKF1I6X7U9nhGKw5SJuIk5NBZULNXcoDhpnbb64@lists.infradead.org
X-Gm-Message-State: APuU4Z8yxor0GSbi+vz9XqZ6kpKkUkOVM/KS1NbjYDx3tE2PMZAAtxPQ
	mbov+ChAxDCrr007NRxi5J4cRcUP8gDWpNo5AOzjuF9zNeT+qDxiOxOfiZGkuLR5Hag=
X-Gm-Gg: AZFdTZdG78t9ubEoBU4TmrhAA/+lE/foYc3eT0qCbxCvoDTt9NkhC8A0d1AiqdaF4eJ
	/MB4fBKhV4DjkhLtfkpgksNRlMhObibo2MCAtkMZdThbR+Dqcdoa5ShqsFG1IEf0MWAPfQb1xqm
	ZSimsUM4I8yJvTJJtUH8vXoO1pI//MK5nC/mqnOxqwsAqVITi+lhMa865Q9UUK6dv49oE7w084r
	jybeIDUeWoYAmd3E9mdxYNM3P+Fg2+N9G2a/8x7utNGXqvPfHOWLFQu/VaebimsIo59y2bwhzUf
	4jpUD1k9JtHWe62BlsywtUc0ANt8ompjCKGoJnH1/F33wF+v8qahvPN9lXduyAKVlRkdAZ6Jaor
	7l8+KaH52c39vFloqzKE62AApO4+XWVc3mo7uwljPgJ9ZjYLdiOvH5TwcRCl06cm0DsXVfv+exg
	vVqdRmHFvh7qpyxyJnSUVhUBSEHZVlRa4Bmlu0Ez29UzEtCtynfA8JCpBjxWnrp5T2DXVWxkYur
	4CCNihh8iQMkCoYgV2QT4AMSHPSICdOOzHTm0Uv/sb9y3bedKcaD9frtNIyaS1nnC6Q+6I5PRLU
	6GY7lIOZ13aK7+Y3I68+fESjfXdzzyhtx8s6QrrCuw2w5Xa0QvP998XVzKslaeCgMIrtyMljo1S
	mUmWN14A=
X-Received: by 2002:a05:600d:8449:b0:4bb:8e95:8ce1 with SMTP id 5b1f17b1804b1-4bb8e958ce4mr533759945e9.23.1796113598711;
        Tue, 01 Dec 2026 00:26:38 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8? ([2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm510798905e9.3.2026.12.01.00.26.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:26:38 -0800 (PST)
Message-ID: <39ecfb60-c790-4bbc-a45e-65035e8e8a0d@linaro.org>
Date: Tue, 1 Dec 2026 09:26:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 5/8] drm/meson: handle primary plane zpos allocation
 failure
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-5-aa982300c20e@baylibre.com>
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
In-Reply-To: <20261130-meson-g12a-osd2-v1-5-aa982300c20e@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_002640_947783_31E821CC 
X-CRM114-Status: GOOD (  13.85  )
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

On 11/30/26 22:57, Guillaume La Roque wrote:
> Return the allocation error and clean up the primary plane if its zpos
> property cannot be created. Otherwise probe succeeds without the property
> that describes the plane's fixed stacking order.
> 
> Fixes: fd311d880c76 ("drm/meson: Add zpos immutable property to planes")
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_plane.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
> index 3c73fd678fb2..1c65aedd3926 100644
> --- a/drivers/gpu/drm/meson/meson_plane.c
> +++ b/drivers/gpu/drm/meson/meson_plane.c
> @@ -575,7 +575,11 @@ int meson_plane_create(struct meson_drm *priv)
>   	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
>   
>   	/* For now, OSD Primary plane is always on the front */
> -	drm_plane_create_zpos_immutable_property(plane, 1);
> +	ret = drm_plane_create_zpos_immutable_property(plane, 1);
> +	if (ret) {
> +		drm_plane_cleanup(plane);
> +		return ret;
> +	}
>   
>   	priv->primary_plane = plane;
>   
> 

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
