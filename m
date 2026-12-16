Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1366D606A320
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 16:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z9ciZE4Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=H4EpihNx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kfzUtwPk2tEsDiX8UZuNgyKGmFNmoG9Q0abZqgSlJDE=; b=Z9ciZE4YwecJJsnzebTD9Kb7Ji
	2w595MVqnN67AQnpe4xxCThfSSVtfHUNMyFEW6Dgc3nwqEHS0S4S3GXFNHan+JOWkCw/IZ3DGuJGN
	npPBVGw4FjGs67PkdlJkAWY5gE7V7ZRbMM/e+ljvxO34dAWpnjkCO8lmNE/wRxFDpxYxDrNIP+c61
	cnfYaCj6kzy7C6x48OWJFZVCJYKjvuEBzoqbwRmrHMT+KcxXe4dkrVKlaQ2FYW3fIx614Tp2A/+3C
	RstQzUZx1wpSDxmroju1eADKdZmCqWoJgXWow6OIuskR0OBRInuXAp2PNolspxg2ug2vx5RE8uOo9
	EYMkustg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrwQ-0000000EPHG-0lec;
	Wed, 16 Dec 2026 16:33:22 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrwN-0000000EPGA-0zAM
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 16:33:20 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so18472505e9.3
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 08:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797438797; x=1798043597; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zR/nvBsWHF4oPqH6nhgV0V8poind3swEhNlq4+TewBs=;
        b=H4EpihNxnnAy6MLceKdqjBIpMp8N3f34vWoCx2yTHmQfenhiYpsaj9hRXnCsKCbrfj
         IUglbu6Cy43ni5VIViN5DXbaNmpkKQ+dJBK8KBBndjr2zFEokzSR59L1RFFS5HR3EW9d
         Fex5D98qJWMgbOVOzXpwNOhfbg2eC5VK0Z+GcmsofMyinhM9GicAzXZVWdniSB0orZYS
         CAavasraROidQ6OP206gowcrF8a3cmtjnzlMEqzz/OyiB/lu9bjGx1Zd4xqqL0Mt7Sr0
         NsX2ZjWINhfLoFyAiTAsLYR9Gb4yJF4148haeZs//A8ywVnmvvGJsepK8/1s2lPSMMcY
         Ochw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438797; x=1798043597;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zR/nvBsWHF4oPqH6nhgV0V8poind3swEhNlq4+TewBs=;
        b=M8tp7KxGJMS6KDdQFHtovWuGLIAOL3GigRM6BLMOAjU4zf4e4Rw1hbPV730StUOeLV
         BVYiTJVsHUBDZ0qOxUubZ3KYWp+lY0M/aioLo81YOUvhNGdc1Tj55wBX1m47eULFAFYW
         j7/h13jQ6SDoHG5xmc4c12cydRXsmRWcH1bkITRwHOSvRGJJp2Z+QtlHR8oTzKA8ppr8
         hWMFbpTYA5CG0yi3FkS9+oFkTiuUSWixYr18PMdhW4anjKwr+8N948aaT7nYpamZyS6a
         XkaTerZ4g+npa2oxZVSa9asbu5JD9gzuGqYEMkJpr8gHehbwCEM8mJQWFyxeHlgnlbOI
         SFOA==
X-Forwarded-Encrypted: i=1; AL+hErHfUMFG9cBCOXt8uLCXdHW7I+7zfwXo7yGfoNoWe+zuBRt8AOI05ybAirde3z3Hh4MxVDRgaKm3Tabwr+aJ@lists.infradead.org
X-Gm-Message-State: AB4q+uHdfjsj7gDUjs2TFXWLwqsFeHsiQ6mpKLxCe8CXcqvJ0XgS63FR
	3qrlibpXW9B27U3py0yH+Xz5sURDOxQj1WMiYIGOGnXfkVzTOK8h7+XDMnfKxe4tvRI=
X-Gm-Gg: AZFdTZd5iFohVajbaDIaXSiRpM0LuDblnusKZi9R2WuvCD3IIgEYxAuSE8/2/6O35gS
	BuYb+fKwS+fk9CUOTrb3BQBoexJbQtS8SjimhDZ1B+J74RGUilOcpBtMgbi3wMri2OOZbxiOJY+
	xpOqxHln2BR59UbpmNRTQ7yNaFu93HjGiJjOkW+pGqp6zbhSt0rC8jULX7kOifhcwl3Ymw/3vKC
	KAshpHxeDCreJJDxWOtJd0kikfdhlPy0lRZYhikJOqtP6rPQvZTFGim/2VN2n1mqkfxjjiU5Wgf
	zDPgQtU712mHuCxABof0wfUA12MK/XdEEQ5jBuCC0T5uRHi+GheTyHyXbjVxNJljnJzOlKFBHZG
	c24hgE7Xq6Ri3nN5NxVdx+ZbaUK5eUUZnx7CUeSTO43iTXB9nYqES2Bzh4G6bsZdrB/5LcLp6i+
	LJj17P9+7Kj/6p1uOHZ3v6/2WSgnfSSmPE7nuZ+1TlgFw2Jja83ju9BQCR02QF/Vk7wWGW3w+CB
	KD+sIp7KTBoUo1ViMR4BAZ10ZIsc3LxL4xM6oxEAXBOhGG2sD76ibAkyc5wxFeoxNH0X3tX+ZCZ
	DXnKcBnzYhZdh08CGRyHtzLwefFYvAx/0ilBtNYrTcSGUBHpHUAXpC2Ya1QbcSPQBTNUrohNtoU
	cZM227DzRbLxlBHtn2DWuyuReeZhqYg==
X-Received: by 2002:a05:600c:350e:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bd936bde51mr56210555e9.18.1797438796607;
        Wed, 16 Dec 2026 08:33:16 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:77a8:e8de:7c85:22dd? ([2a01:e0a:106d:1080:77a8:e8de:7c85:22dd])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm119731915e9.9.2026.12.16.08.33.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:33:16 -0800 (PST)
Message-ID: <d3e6a01f-87f3-40d1-8112-a6c8e20f5ffe@linaro.org>
Date: Wed, 16 Dec 2026 17:33:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 2/3] soc: amlogic: clk-measure: enable the bus clock
To: Lucas Tanure <tanure@linux.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20261216161258.1715473-1-tanure@linux.com>
 <20261216161258.1715473-3-tanure@linux.com>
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
In-Reply-To: <20261216161258.1715473-3-tanure@linux.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_083319_314672_1A09FFCA 
X-CRM114-Status: GOOD (  15.90  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 17:12, Lucas Tanure wrote:
> On the T7, nothing enables the clock measurer bus clock, so it is
> turned off at the end of boot as an unused clock. After that, every
> clock in debugfs reads 0 Hz. Enable the clock when the device tree
> gives one.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   drivers/soc/amlogic/meson-clk-measure.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/soc/amlogic/meson-clk-measure.c b/drivers/soc/amlogic/meson-clk-measure.c
> index 645da75f3675..78d73006564b 100644
> --- a/drivers/soc/amlogic/meson-clk-measure.c
> +++ b/drivers/soc/amlogic/meson-clk-measure.c
> @@ -7,6 +7,7 @@
>   #include <linux/of_address.h>
>   #include <linux/platform_device.h>
>   #include <linux/bitfield.h>
> +#include <linux/clk.h>
>   #include <linux/err.h>
>   #include <linux/seq_file.h>
>   #include <linux/debugfs.h>
> @@ -2000,6 +2001,7 @@ static int meson_msr_probe(struct platform_device *pdev)
>   	struct dentry *root, *clks;
>   	struct resource *res;
>   	void __iomem *base;
> +	struct clk *clk;
>   	int i;
>   
>   	priv = devm_kzalloc_obj(&pdev->dev, struct meson_msr);
> @@ -2026,6 +2028,11 @@ static int meson_msr_probe(struct platform_device *pdev)
>   	if (IS_ERR(base))
>   		return PTR_ERR(base);
>   
> +	clk = devm_clk_get_optional_enabled(&pdev->dev, NULL);
> +	if (IS_ERR(clk))
> +		return dev_err_probe(&pdev->dev, PTR_ERR(clk),
> +				     "failed to get clock\n");
> +
>   	meson_clk_msr_regmap_config.max_register = resource_size(res) - 4;
>   	priv->regmap = devm_regmap_init_mmio(&pdev->dev, base,
>   					     &meson_clk_msr_regmap_config);

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
