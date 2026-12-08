Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C36606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue,  8 Dec 2026 16:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eIOpnokv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KdvwzDjp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gadOqqZGyErNcDtJT765013Co4PCEv0fSufRm3t8oO8=; b=eIOpnokvbM0HscN2y4P/9Y3fkr
	QtaZKXWMACoddK03V1P6w0clGy0Gsn/POZfsta6CPpmUk3fmbe4NQk26ONRdGqolwSzmojO8YwLba
	3JtlpGQcakPAsR0T4jtBgCIDAxcGDJjSHry3N26QPvJDMvyeXsgZg6XMZuf31VMaUrMWRmqvQ4kUD
	4CfXg8D/rOzM1E7YnOTB+J+kal1w+43Y1Lezi4nD3AkqE/xV90/n1YTiUZZSPmR/bSoMcENmad+qh
	6w4W5dqHolRUaJ9Q9av1QI4asgTAavHtrz4GioYHmuPbz/BeYKr4eGhoKL/c7MkobPGfTW5z3myG+
	PeupUYLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay5j-00000009c1v-0W4Y;
	Tue, 08 Dec 2026 16:30:59 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay5g-00000009c0A-04bZ
	for linux-amlogic@lists.infradead.org;
	Tue, 08 Dec 2026 16:30:57 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4b467581b98so36574095e9.0
        for <linux-amlogic@lists.infradead.org>; Tue, 08 Dec 2026 08:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796747453; x=1797352253; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fT47az1QJD2yzg2HVZ5JWjZHRjY90ccwJcpIWPy2ZYY=;
        b=KdvwzDjpMvibymeID+2ApwI+TvDDbVuRWL1k5eZbi28Z9RVvriRM2pDcHeJbN1v8e1
         Z++XeoPFQZSlgzegBTZA6c5QBZp2kTsZeX7oT4ZZWC/7mUAL1weN5yS3/m4KxVCThy2X
         L0LW4pVJJ6wHBNRSX7IJ3FW4YL0PPUFRpxKru8sjwB00yBSC0Y5G9HW0y7pHC6tfqjrw
         1sKnAS2kRVZ9FvPRM/GOf21PR+K1KJZNmmGfX+LIoGi9E0Yz6EbvWy1NO/Qs77+6bgND
         LdFvZah/8lgFX+H8jEC5JztiXrKgB6hmmig7k1JyFvIHwAXHw1GfEhaKNk//wMD+oFWA
         aOyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747453; x=1797352253;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fT47az1QJD2yzg2HVZ5JWjZHRjY90ccwJcpIWPy2ZYY=;
        b=vwICr4tRe1ciwzdl6ITPjUbvChSW6MB+NuAtlT6f6y9+qzvfq0xFKvr3lkhP/Fscav
         EjsVGi62shEP7cJaEj2rDLEjkyiM8NOKBw2daTj62KjAJyAo/zvtBNZnUzpMinb5MTIQ
         Wx8jUPK3s2N148ReIADX5EOW6FEN6RwohWmQstRlUPb74ZCA7Quy6nSA8CoDz/vBSXzu
         IxeXlnjKvNKo+YLctFOfE+msL9mJn0LlklFbw/gwHIsFubmYViFTfNDNKMqvK3x3pmqu
         uNyc941qxPkikj2559dEQicWWzhzHsZAv7Exalq77BI+ftBold6P4/kwp7nRmctMg0GG
         9rSQ==
X-Forwarded-Encrypted: i=1; AL+hErFsLjVZT+WqrefF7cJ5p8udNPDQpqZYon2X1WAiQMVgXD5lbNshPTWhB4M4HFbcEqY+xZhq09BTzmdxiPg0@lists.infradead.org
X-Gm-Message-State: APuU4Z8+d/LhTpNNbc+FRyGH1GAuZhlWpX2gfL+8S5Yqwy9ktduaCaZ5
	cUbrT/yQDPP+e6OJM5SnTjl/nT6PGw/fDHgnMF9B5l9pWjrGyfKvofCqdCUH7NzLEcw=
X-Gm-Gg: AZFdTZe0GSs1m9/9oZOZT9+xCJoWzZquyR9HWmNiB0PqnLg9DVg+b0doinhmhdu99Xu
	h4U1YYOXUofqAS92Hox5dA/+9iUkXv6Dyw+YPiQBuy7PeGbenrgihCZ34UXb8ddHnFlrpyp9Pon
	o7wsEb2awfVUMYq9E3qh+98nyLWih6qR7VzPbnSdVzvrwVGa13xNNrK1D4JKKIuQ6giLsy8sVkG
	0ooOJaQ46FyW67VEi0T38Jq6MZTZrgtU03WNYiR1mdD6ruhoe/zwsn5i5llWFGWcctuud94yfsz
	m/sc90HFDWKNqYY+ch2Ezt2yMuJ2sKWlrAESz6HkLD8mIJhgV0VB+YTdg282bshfYKJzGicIQer
	wQYLCRKjMpyt+97g/F0+g8T7ZMuPHBqUgTxaIPekGFP4fxyg8sYrEpBgM47rpDl2RAieU0CuI5B
	6nw0bu2aUaw99RJc5Fohd/toSpTMfxNvmJwh65RtVE9t8O3l8ndUlwhKv1udTTAdbRzfd9CBPsg
	ZtWO/ZJNcLKkxkL/3hLlTz/FzD9LWpLuPweURGLmmJA748mRWEaN0UWrpG3CnF5WrKukyItvhIj
	qxOS7xDv5GuAcR0uK06Hhvld1jhXBWfVxwwCTm5d7DsfTczxuRkJsA7P18mIxWf9ZxhE3iFlN9Q
	2A7SShX5z
X-Received: by 2002:a05:600c:4fc3:b0:4bb:52d8:73ef with SMTP id 5b1f17b1804b1-4bbeb913aadmr309385285e9.34.1796747453121;
        Tue, 08 Dec 2026 08:30:53 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5? ([2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad703sm32205f8f.47.2026.12.08.08.30.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:30:52 -0800 (PST)
Message-ID: <312fc06f-8019-4161-976f-c26d552a4a08@linaro.org>
Date: Tue, 8 Dec 2026 17:30:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] drm/meson: constrain the DW-HDMI regmap range
To: Zinan Zhou <zinan@mieulab.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20260718090710.70534-1-zinan@mieulab.com>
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
In-Reply-To: <20260718090710.70534-1-zinan@mieulab.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_083056_108560_5726C82D 
X-CRM114-Status: GOOD (  15.69  )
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 7/18/26 11:07, Zinan Zhou wrote:
> The DesignWare HDMI regmap declares 0x10000 as its inclusive maximum
> register. A regmap traversal can consequently read one byte past the
> directly mapped G12A 64 KiB resource. It also treats the Meson TOP window
> from offset 0x8000 as DWC registers. On the older indirect interface, the
> address is truncated to 16 bits and aliases register zero.
> 
> Limit the regmap to 0x7e12, the last register defined by the supported
> Synopsys HDMI controller. This also keeps register iteration below the
> Meson TOP register window at offset 0x8000.
> 
> Fixes: 3f68be7d8e96 ("drm/meson: Add support for HDMI encoder and DW-HDMI bridge + PHY")
> Assisted-by: Codex:gpt-5.6-sol
> Signed-off-by: Zinan Zhou <zinan@mieulab.com>
> ---
>   drivers/gpu/drm/meson/meson_dw_hdmi.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/meson/meson_dw_hdmi.c b/drivers/gpu/drm/meson/meson_dw_hdmi.c
> index fef1702acb14..1004108fb7ca 100644
> --- a/drivers/gpu/drm/meson/meson_dw_hdmi.c
> +++ b/drivers/gpu/drm/meson/meson_dw_hdmi.c
> @@ -100,6 +100,8 @@
>   #define HDMITX_DWC_ADDR_REG	0x10
>   #define HDMITX_DWC_DATA_REG	0x14
>   #define HDMITX_DWC_CTRL_REG	0x18
> +/* Last DWC register; direct layouts place the TOP block at offset 0x8000. */
> +#define HDMITX_DWC_MAX_REGISTER	0x7e12
>   
>   /* HHI Registers */
>   #define HHI_MEM_PD_REG0		0x100 /* 0x40 */
> @@ -564,7 +566,7 @@ static const struct regmap_config meson_dw_hdmi_regmap_config = {
>   	.val_bits = 8,
>   	.reg_read = meson_dw_hdmi_reg_read,
>   	.reg_write = meson_dw_hdmi_reg_write,
> -	.max_register = 0x10000,
> +	.max_register = HDMITX_DWC_MAX_REGISTER,
>   	.fast_io = true,
>   };
>   
> 
> base-commit: b0a652436b892eb9a036a031b33099dca036faaa

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
