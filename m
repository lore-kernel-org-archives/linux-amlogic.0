Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09A8606A320
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 16:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wY38WcSG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=s4YWO/gM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vg4EWLweOsKkDqbpCLz8ZXLMAywWvPfKPjUyDOxEQj0=; b=wY38WcSGjq0KEFQadIjyhHwjlP
	NptPzPNy7/QbEHGWHyRsDTwZ1qYss6NnbJFi/MTuoMyO1Y2JYkro2kAtfkUmV+OjG5053DWV/WW2L
	/nU4p7sdsfuJJsM3059UIwo341xsuDlEz2oJwbuW7u0uDD5lWTrfebeHQ8QXeJZu/Bojy4zPtD71V
	vRtpJvgrJGw0q5D2flKh5c50kvo9a9wdKtj5kVPQoIUEgNoedTuifPemRzuP23bfEJ0KWQpZ2JzH2
	M6LjEA/cj3LN7iwCOIy7E5OHZmJayw9sHBDwjEdl/xMfxVtrVXjBomYDZIzlPo8KNmj7PBEaUFPr2
	8aMENeVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrwa-0000000EPLR-1QBt;
	Wed, 16 Dec 2026 16:33:34 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrwY-0000000EPJj-0ILT
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 16:33:31 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1369746f8f.2
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 08:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797438808; x=1798043608; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J4+Kjz4GFH6hSgVKzIICu4dOY+en8lQRBm3YAcp498Y=;
        b=s4YWO/gMwzJh2Yoe4zS5l/P/5eC550jObR5d4kAW7vrQDBnGCYUh3mTooXoJe0qabx
         fpjJzygqpXGUpwkCj1qrDo3iA8UGCToSb3bHJ0SpHAZoAHiOFBMFzwdwi4dEoLWoS7Aq
         duJkpzAXaugvpu0nRnrvBMcQ/pX6fOoESCDbZ4dqJ8umV4YISg0srIRHaIQAjpHjb2CV
         pvIxXlPUqwy+hmVJV0zeHXJqJZ/L9kcKVfaki1KhQ0SRFOr8Z1Tw0CUyYnrFhmNMHSte
         6YZH0AbGsYVUUtn4FccSyeeALzI898tf+kjvBkE3LlvWfSUMhcgAUmA3IJCBfb0MjqA/
         NAig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438808; x=1798043608;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=J4+Kjz4GFH6hSgVKzIICu4dOY+en8lQRBm3YAcp498Y=;
        b=EWClP492Yss+JqvuDG0GEOioj0U/jNntm+D6IgkZItNjkPbufOcn0Mcdl9PdiOfGRQ
         q73+MmSMOk6gf0M7SiaL9dGJ2LUb2pkKwDpp1x4640lfFSXcx3XwvdOc88x/DWieJjbC
         udqw8tji8vn2o7VTcbmuFjbRgiTAfi/97+oDgBM4D3iubZO4zefmXwFhCRFrdZ7Yd2xF
         1NVD87AWB5ezszaghwebQ75SlUtNX6eB5w0Q3IQJpATOvFlMob2MADoio16UMRp5oGID
         vf+KVyFHgsTB9/kAYs0CyCUmos1wXnUMrPvfT0iRZr01K8yQMFLCfP02cimBd9KcZpGW
         vX5g==
X-Forwarded-Encrypted: i=1; AL+hErFCCu6T79dBIvkQKPr9BcmRfvyADZFyhWqLk6ETiMkZW+qTrZjIl3gL3OAd8jNInNvECdnrts3NFRVgUdEa@lists.infradead.org
X-Gm-Message-State: AB4q+uHxLNCcrfFRoY2lLpcNcLvOpqJMaJQJR5n6nbBMxLXEVCy/OfiF
	2sOURJ7nde1hVBafH/9GOoW9dav/wk+HUI9KRIP0gWzb56BU4OK+pFnoBjW5EYHhMDw=
X-Gm-Gg: AZFdTZcxpYiqU+LGjJ8VJtO8yZ5RlQIFGP13Y2nl4nvra44A8RS8Z2c0axQrvQYKcMC
	YbvDoqwWzR0UmWmdWgFyLKylER9NQDMy1sBw/VugIvKdFHEmJkLvF/k5ZaGV9yoWXiA6BMKaWwb
	2IPiDjXbvk6C/jPSmZZZuwSnK4He5mJUr3nSzFE1S/RTl8KgMRKwPEluGqrik/ECAxoVaIdpjJw
	hYflxXabgm7gcof8w7DTVbq+V7W02Ji0Uw2JVEfYa9z45dgkQiJwl3dBp5XViCPHjU86GgyV8Wj
	EFqcAmdL1w5hU3UvrS3+zMWs7ghABDOsTBgQfSQXZxhXx6v029kPuWwxAWLTqNI2l8IlFPz+hVX
	y60o+BoNp0SPcU+xYOTE0Ab35Sq1kMhbFlVxXbGvda3AMxR0r0++TiSgKajmbQ2f6a9M9GE6WtG
	xmBYTFQlc+qZ7jl7VgyTb5XZzA5H4rTsVd+A3oJmK3xFCeJehRR6obkVFfNohIfS32OESO7NXYa
	Wkd8r0tEIqOP9yY+prA3wwb2H/UD9pPMShWj8VzI/ncjW2ImIpC7r03uU92sRT5J9I28TYsjYyA
	kjwRuQ76zKdsBfNVvDEBFejqNsx7LvTL7O4N6p6i1gWdIAjJIbpU3fNrSjM2vg6h4n3ahx/upGB
	+x/T3KFAo0+WmsvrQbSD3ZRq0LZn/ifvSHAVQ0f5uRuJXwO13UsWk
X-Received: by 2002:a05:6000:2f8a:b0:4e9:c152:4235 with SMTP id ffacd0b85a97d-4ea5ccbefe6mr6275437f8f.54.1797438808023;
        Wed, 16 Dec 2026 08:33:28 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:77a8:e8de:7c85:22dd? ([2a01:e0a:106d:1080:77a8:e8de:7c85:22dd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm6991352f8f.10.2026.12.16.08.33.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:33:27 -0800 (PST)
Message-ID: <9e14e6cc-3a85-4fe2-9ae0-2240068cbf8b@linaro.org>
Date: Wed, 16 Dec 2026 17:33:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 3/3] arm64: dts: amlogic: t7: add the clock measurer bus
 clock
To: Lucas Tanure <tanure@linux.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20261216161258.1715473-1-tanure@linux.com>
 <20261216161258.1715473-4-tanure@linux.com>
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
In-Reply-To: <20261216161258.1715473-4-tanure@linux.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_083330_138148_E2C194C8 
X-CRM114-Status: GOOD (  10.42  )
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
> The clock measurer node has no clock, so its bus clock gate is turned
> off at the end of boot. After that, every clock in
> /sys/kernel/debug/meson-clk-msr reads 0 Hz.
> 
> Fixes: d0a92020bb87 ("arm64: dts: amlogic: t7: Add clk measure support")
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> index aacdd0db1ca2..a44fdab1cd97 100644
> --- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> +++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
> @@ -738,6 +738,7 @@ pwm_ao_gh: pwm@32000 {
>   			clock-measurer@48000 {
>   				compatible = "amlogic,t7-clk-measure";
>   				reg = <0x0 0x48000 0x0 0x1c>;
> +				clocks = <&clkc_periphs CLKID_SYS_MSR_CLK>;
>   			};
>   
>   			pwm_ab: pwm@58000 {

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
