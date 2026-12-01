Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFBB606A32C
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 08:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dVgEi2GE;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TX3fqt5K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xjAyul6m0mrtdQMdiFHqyZMiGAq1KzAM5GS9b552hLA=; b=dVgEi2GExPKpjrbF65yaIzl/zt
	tLjTpTh3ltoSpcgGhhOyiG09ctHc1mk72rwapkewDZk9xuq2EuXRLfIaWMA9JdrmZfzDdBa1iUOwr
	FdmNoMZVkicQfuKnthwD8GnyUiy/UUxBl2w6/3MpEUQuYNQGE3jfNcbAxd54yhdEa9nzCSF1+c/PJ
	G10s/zyDHbeenyu5UUxp1uotBbaTER7L9CLB16l8wkh6YCNcIWSIOtTpHGkg1T7U7XdWIX9O+iCZv
	mBSiSpI6UU118pRc+/HLLo7BCxdDSaiMdYsu3sA0PCzXMu93/HOXiHeX0YttdPzDSKD3Ts8D+RJml
	X0TnOX3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJE9-000000070Xn-41jE;
	Tue, 01 Dec 2026 08:28:41 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJE7-000000070Wk-3eEF
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 08:28:41 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4b467581b98so106350485e9.0
        for <linux-amlogic@lists.infradead.org>; Tue, 01 Dec 2026 00:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796113718; x=1796718518; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A6l9+/3otAYukGRUDWR5QKHXK54S2Hf6P++jsETTVKQ=;
        b=TX3fqt5Kj8HhCQbHU9JjupibkkkZ5yY5CUxc+772SPtduaC6ezdgEkZ5Oa4zGICXiS
         kLfg+d9fOiDxVibbPe9xsa2DA1V93hHRyazkMEDKBgv968vIm7inbRNhJrSd7b7Jl6Vd
         P6nheSKZDec45bcNcPxbB/FSUwcUnW2g//zSkXccaFVvfNJ6EgDCn5c2DqQTBaNYVFtb
         1TdR8E8O/t43kcQqnyeroLjBk2lzBF7HnLtD73t/Qfixu8kfZXwksc4Q5VvA5zRH3aTy
         RJp12SIyMkKrrK3ykVuBSGSuIAgJOkG5mgsOOenhGz0a0COpqgPINXw77Jv0NmgiytdM
         9ONg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113718; x=1796718518;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A6l9+/3otAYukGRUDWR5QKHXK54S2Hf6P++jsETTVKQ=;
        b=VurHWoYfkdezUeSWB//UWXVKrMDFHgVUMjoLUW+DeYZUkQ5EzPFsAB7F4N+KSvv0Pf
         UAzCpDRUqg+UJGikinDKJ5GpFF/K5MWqsy1Sf9wTyuJ1Tk4oOUYJ68HqtQxUFJWyPr5N
         vlzxYdvHXUF5J6joIwAqArrDIqf8qF3wq5BOw6X/43xEOrAIkAyHyHWx/QxIo6mmHIL5
         cAXztydI49DYlAXVkTIAJoDnCGr7SRKYM+diGq4isMDupXS4BVrbScjOFLZh2egmacWQ
         A5IVMiOt3HJXjdHW1ICoJR9tKYSb+HR98NKHLbhukP/q9yw7MTRp0NndHqUYVGs2bt5V
         mmOg==
X-Forwarded-Encrypted: i=1; AL+hErFr5PXTnd8VzlMoqldwEmZvY+uAbJtMan5r2DeHAFZifuL+OQ2iCsOVOnaNNiSKnl77BwObJawNSgGMVlO6@lists.infradead.org
X-Gm-Message-State: APuU4Z+n3aE6QAhmAojJHn9BNGPzCL+m1LziZBWnGvoVzYx6uoudhqsP
	9YpR1vLUvzkirs6RY7pGXcPju4m+vbw0gtNO9/378FIPI4dZI6wnDyJZZnFdZTe5gZw=
X-Gm-Gg: AZFdTZdnBY7BUcTqC3Ih8uH53nKCMDPOgNv0GoHldta94KH6yuG+XjOWgKJWSFBtsA1
	Z7xQw/D+q1OXG9AswpMzkjccvLUOQZRyaynb43eWECkEfHLr5pDak5OkmRItCnZVLCtXLaxouN5
	ruRUSuVFuVbYeEdqpGgVk9qp0Szzsfty+fK5Z2XSfeucrSSKyJaYpSViPBb1RSxWLLMV+qz04WM
	daTWAe3ZXASnBPd4d73kE8Mo93JFREKKPn1n7oH3TzEees3fPLqjGHsDsvG/BHJ/RzKG2F4rHx0
	+R83ddM50WuqBsi0EJ1F5/AA7YqogakQaTFEKTqs+w8HeCuw0WDpPYGIGCoMZb20o0YcYU1Mtjk
	G55B37BFCKX5mbRXJhO20UWYY9bDgf+Y+VGk2HCOQfB01jEqu2aEvWQTirwwfIkxjHSjiH/itUH
	ZNiNtHlfaUdT349l7yiEE7ZAJ7tnrAQUKbD3K5OdsxaoYbSezx1aap41REYRhjFuVexJQ4+anz1
	cciMJZzo2xAWFTPYhVo03j9xjj4rfHtjUqRQRVFWAYq+B5jIznLGfn98QliaLJ7H5n+l6+O+bZu
	Gd3bE6KUs2nCzaW/6jvblinTLE8F7XAUwgwC4bhAKKBY5WB1aYkct0C5TRogScMJZo22RMDCQO5
	sd8MKGd7q
X-Received: by 2002:a05:600c:5249:b0:4bb:665c:a078 with SMTP id 5b1f17b1804b1-4bb8893a89bmr728686575e9.28.1796113717984;
        Tue, 01 Dec 2026 00:28:37 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8? ([2a01:e0a:106d:1080:1a4a:b6e3:6c45:fba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm572016165e9.1.2026.12.01.00.28.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 00:28:37 -0800 (PST)
Message-ID: <b43c8837-66db-4ef0-88b3-5407740bb77c@linaro.org>
Date: Tue, 1 Dec 2026 09:28:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 4/8] drm/meson: parameterize the G12A OSD color matrix
 setup
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
 <20261130-meson-g12a-osd2-v1-4-aa982300c20e@baylibre.com>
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
In-Reply-To: <20261130-meson-g12a-osd2-v1-4-aa982300c20e@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_002839_956880_5FA6C107 
X-CRM114-Status: GOOD (  14.28  )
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
> The OSD wrap matrices have the same register layout at different bases.
> Select the base by OSD index so both RGB planes can share the CSC setup.
> 
> Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
> ---
>   drivers/gpu/drm/meson/meson_viu.c | 32 ++++++++++++++++----------------
>   1 file changed, 16 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_viu.c b/drivers/gpu/drm/meson/meson_viu.c
> index 2716d970fe8c..eb6a6f44cb2d 100644
> --- a/drivers/gpu/drm/meson/meson_viu.c
> +++ b/drivers/gpu/drm/meson/meson_viu.c
> @@ -78,32 +78,33 @@ static int eotf_bypass_coeff[EOTF_COEFF_SIZE] = {
>   	EOTF_COEFF_RIGHTSHIFT /* right shift */
>   };
>   
> -static void meson_viu_set_g12a_osd1_matrix(struct meson_drm *priv,
> -					   int *m, bool csc_on)
> +static void meson_viu_set_g12a_osd_matrix(struct meson_drm *priv,
> +					  unsigned int index, int *m)
>   {
> -	/* VPP WRAP OSD1 matrix */
> +	u32 offset = index * (VPP_WRAP_OSD2_MATRIX_COEF00_01 -
> +			      VPP_WRAP_OSD1_MATRIX_COEF00_01);

You can simplify as:

offset = index ? VPP_WRAP_OSD2_MATRIX_COEF00_01 - VPP_WRAP_OSD2_MATRIX_COEF00_01 : 0;

Or define:
#define VPP_WRAP_OSD2_MATRIX_OFFSET (VPP_WRAP_OSD2_MATRIX_COEF00_01 - VPP_WRAP_OSD2_MATRIX_COEF00_01)

and:
offset = index ? VPP_WRAP_OSD2_MATRIX_OFFSET : 0;

>   	writel(((m[0] & 0xfff) << 16) | (m[1] & 0xfff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET0_1 + offset));
>   	writel(m[2] & 0xfff,
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_PRE_OFFSET2 + offset));
>   	writel(((m[3] & 0x1fff) << 16) | (m[4] & 0x1fff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF00_01 + offset));
>   	writel(((m[5] & 0x1fff) << 16) | (m[6] & 0x1fff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF02_10 + offset));
>   	writel(((m[7] & 0x1fff) << 16) | (m[8] & 0x1fff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF11_12 + offset));
>   	writel(((m[9] & 0x1fff) << 16) | (m[10] & 0x1fff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_COEF20_21 + offset));
>   	writel((m[11] & 0x1fff),
> -		priv->io_base +	_REG(VPP_WRAP_OSD1_MATRIX_COEF22));
> +		priv->io_base +	_REG(VPP_WRAP_OSD1_MATRIX_COEF22 + offset));
>   
>   	writel(((m[18] & 0xfff) << 16) | (m[19] & 0xfff),
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET0_1 + offset));
>   	writel(m[20] & 0xfff,
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2));
> +		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_OFFSET2 + offset));
>   
> -	writel_bits_relaxed(BIT(0), csc_on ? BIT(0) : 0,
> -		priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL));
> +	writel_bits_relaxed(BIT(0), BIT(0),
> +			    priv->io_base + _REG(VPP_WRAP_OSD1_MATRIX_EN_CTRL + offset));
>   }
>   
>   static void meson_viu_set_osd_matrix(struct meson_drm *priv,
> @@ -426,8 +427,7 @@ void meson_viu_init(struct meson_drm *priv)
>   	    meson_vpu_is_compatible(priv, VPU_COMPATIBLE_GXL))
>   		meson_viu_load_matrix(priv);
>   	else if (meson_vpu_is_compatible(priv, VPU_COMPATIBLE_G12A)) {
> -		meson_viu_set_g12a_osd1_matrix(priv, RGB709_to_YUV709l_coeff,
> -					       true);
> +		meson_viu_set_g12a_osd_matrix(priv, 0, RGB709_to_YUV709l_coeff);
>   		/* fix green/pink color distortion from vendor u-boot */
>   		writel_bits_relaxed(OSD1_HDR2_CTRL_REG_ONLY_MAT |
>   				OSD1_HDR2_CTRL_VDIN0_HDR2_TOP_EN, 0,
> 

Otherwise:
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
