Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656C7606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 08:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hn2EdR5i;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MZeP77Wb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LVF1xOAX4N04Z/AfTZ1SbKtlJUjMqN6YwB1a4wFIiHQ=; b=Hn2EdR5iZDCLAeAMxPG5IVwbYU
	P95s9Idppxs9Uv5ZkjVSVFltA7xyfX7vV3LoAiKLW72L+PY07sYo3TXJDf7YDIxkB74MKjt+697WK
	5oSaCEb1VrylP8IkYn3L345K/jxa75S4+gzM7/HasWCGVxeRmBVk9Xp5ruluLDGWRVkWvKzw4wEUl
	bqnUd6x097El1+TlkUunMaTUpbymBUYfI2q0GO1JAJS4ONudN0gJ+DDsgDpEtWlSVcpdzCHSR0czR
	mcHILco8Za9S3KO8TQ2Z/eyi++mK4/P26k6DvzFWTxNhCyznlSrAEgUqYJF4LJvwGg0tW2DtZDIF7
	yjDLYLBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvfF-000000001ip-2Kn9;
	Fri, 11 Dec 2026 08:07:37 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbvfC-000000001iB-3wiZ
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 08:07:36 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4aa5833c263so373627f8f.2
        for <linux-amlogic@lists.infradead.org>; Fri, 11 Dec 2026 00:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796976453; x=1797581253; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UUO0KdmOXAwQoJEeMKT+VQTpVJ6hhF1SfB5kasVzsFw=;
        b=MZeP77Wbx/wGSyXvZGeVH7Uiv9W25bkkNLbR5aIMRgy51VzbEYV65r7TA0HxzBDUlQ
         wKiQKYeWXahLlTKxpro00DK2epmbGWjxMoSR/y27UvdQqysyjkYnXuTtk2ldAB1mC2Rv
         JkzR5akkviYtICZ3g7Wo8b37hy2nl1ypp0o8qri57+X1vYsissEU1aGRd8Atmfp72QxQ
         6jwW5eVwPcscbt12T1Ab8f4WWGVtw0aXaY8blCEU3r5cCn5ui1R/Q0Rqd9tP2eDkJt2q
         KFqhTY2OCUpuc7UKHIFMpCCZD8AETLK7IMIkMH1d7fClLUHqlKRaNXWKH2mGB2EBDWnV
         9Hvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976453; x=1797581253;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UUO0KdmOXAwQoJEeMKT+VQTpVJ6hhF1SfB5kasVzsFw=;
        b=x8/t8mpHr+26F8/OPEksUyBcN4AXGk9sUQckngH5QHpftHZv9IAUZB9lIpGQjbLj10
         O8FKHwSaaRrOg6/UPNcRpyrAOG3ZWLlWCZgYLQXYYDWq/BDpwijV+O/eYuwBeDV5NGeo
         33zYCL0UIz4XcA91s0IWqTwQrqvjWx8HfOQRM7RgRjru4QH0dlleJgPBR66fs5SesGWI
         /3VCZSUQaxVfwV2WNSKfaTFPpny43WrbHWrlqxoVREGyfhAQwqA54S9EDefxEE+uImsE
         /LOZCBTeloVtP2Zn2kFq8JGViOHUx4fMum6MvrO+N2R62CkVQ4LLaLt+BmrWm0M7xNwU
         47EQ==
X-Forwarded-Encrypted: i=1; AL+hErELbcBj2AD+AIfxAwHRMQhecZm8jXMmHkJIA2uXd7G7iFq8QsEpmkiGSW+00ZkvZSKYva+04a7GnZTYZqbs@lists.infradead.org
X-Gm-Message-State: AB4q+uFZpUqnfHm+54S1r2y1VPKp7N59yOEUrUyk78SFDtqIkN+kAbkh
	I/0Bh+qs3A3cgVdBDofgQP7ULBjYoaEpLIq8Fw6nuYyk75us7qnIGSFgttRCh4d/4p/xhQL8dS4
	Olnv4f90=
X-Gm-Gg: AZFdTZc40meJ6+jkuceQegRtS3XcJWrRHmEXHLGIIq7yBgref9ZVjBS90hBRUSkIw7z
	eA9AhsR8thRmTiINIgUaFZEyZIdEczhGrDrz5HmGBqUWVwbOnKyGhyDPHGsotfHttam5AxDX6aW
	7nCrFDwHbyr2LMvfcG81mUrVc6yICFhvvLrAr/epjaKTflFQiCYLYwPMaj0XtW+6s20EIa552Xs
	vkg3ItU4bABPCS1eBDD2bV9E9fD7UhIbyWiYLbk0KjD4t+iUlEqwWpIhAFh5SKXGAbnIdIllqa2
	T0lDrmbKRLDBufuSMcWduZ1WwyR+KQ1tUnYOLudkjNB7OL57rY0ecuAqWiHsCpFM2+s1G0l7OWA
	jjqSIy6V4VKAoFed0Jmcphwds15Ukrr+gz/nQ4JxnYD52ftisk7E3hWSndrNsH3DXgjkx8o9oRx
	o1Lq8OvW9S5Ek84PuuLExb9cpCeHsk8tg4aJF7LiCn3LMJq7eKBH+kifvL7osq2w/9w2Nbj+cSn
	Y3zPeCyebtIq/4DqcN7mu1ZKtFxICfssZj3GOyKM2Lo5jDnPmxYU1Ar72HcSQh2SFGuoFnMrMVg
	6YODeswZ2ZtWSZ5nwOaQS3BudrXXfS9Iofxb4ST9nyMz1XJJkkqi062pF0LEF8A9IJTeNFrb13A
	wYROyTyOQdtp+crJ6lXmlJGcGDoYZCg==
X-Received: by 2002:a05:6000:2992:20b0:48e:b62:d133 with SMTP id ffacd0b85a97d-4e339d66508mr1927450f8f.5.1796976452688;
        Fri, 11 Dec 2026 00:07:32 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:4f13:b985:acb:4d4c? ([2a01:e0a:106d:1080:4f13:b985:acb:4d4c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f6ee118sm3253081f8f.8.2026.12.11.00.07.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:07:32 -0800 (PST)
Message-ID: <a6c1ac3f-dd4c-45e7-aa33-c0863e185dea@linaro.org>
Date: Fri, 11 Dec 2026 09:07:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v3 0/4] Describe the Amlogic S7 clock controllers
To: Carlo Caione <ccaione@baylibre.com>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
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
In-Reply-To: <20261211-upstream-s7-clk-dt-v3-0-3ec9796b557b@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_000734_997996_89531511 
X-CRM114-Status: GOOD (  15.50  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 08:54, Carlo Caione wrote:
> The S7 clocks come from the firmware, over SCMI, and from the PLL and
> peripherals clock controllers. Add the SCMI node and the two clock
> controllers to the S7 device tree.
> 
> This series depends on the S7 clock controllers series [1], which adds
> the bindings and clock IDs used here. Jerome applied it to clk-amlogic.
> 
> [1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/
> 
> ---
> Changes in v3:
> - Add a patch pointing the UART B pclk to CLKID_SYS_UART_B, its bus
>    clock gate, instead of the crystal, so that the gate has a user once
>    the peripherals clock controller is described.
> - Link to v2: https://patch.msgid.link/20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com
> 
> Changes in v2:
> - Prefix all the SCMI clock IDs with CLKID_SCMI_, so that they can't
>    clash with the clock controller IDs of the same name (e.g. PWM_G to
>    PWM_J are peripherals clock IDs on other Amlogic SoCs). The values
>    don't change, and neither does the DTB.
> - Link to v1: https://patch.msgid.link/20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com
> 
> ---
> Carlo Caione (4):
>        arm64: dts: amlogic: s7: add the SCMI firmware node
>        arm64: dts: amlogic: s7: add the PLL clock controller
>        arm64: dts: amlogic: s7: add the peripherals clock controller
>        arm64: dts: amlogic: s7: use the real UART B pclk
> 
>   arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h | 27 ++++++++
>   arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi       | 83 ++++++++++++++++++++++-
>   2 files changed, 109 insertions(+), 1 deletion(-)
> ---
> base-commit: 49db8ad2807a09ca535c26eaac1b4dfe13b8db9f
> change-id: 20261028-upstream-s7-clk-dt-f5b25465e9ec
> prerequisite-change-id: 20261026-upstream-s7-clk-3fbe6f33652d:v2
> prerequisite-patch-id: 9ce04eba818962dbb245b10f1709937eb8054600
> prerequisite-patch-id: a02fe1ec065748194293c458aae0bd6f6e7f152d
> prerequisite-patch-id: c04475f82637c268ace81e969b67c159a1b0ff4a
> prerequisite-patch-id: 8b60ed5e40d0bda09cc368292cdd7cffc621fd8d
> prerequisite-patch-id: 7e4acbe8258ab4bf7b5bfcaa0c7b764b011d8105
> prerequisite-patch-id: b9efe5d77d21ce83acca108e1050c5ae1dfe9701
> 
> Best regards,
> --
> Carlo Caione <ccaione@baylibre.com>

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
