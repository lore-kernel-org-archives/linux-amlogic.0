Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3952606A31A
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 10:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s77tQ+v+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VWxwbeiX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PvOhDeRZp4zOgGc6IwmmGS6vaYrY9rdi27h9OP2cv/g=; b=s77tQ+v++ObgpwV9ZTyzhkL7t2
	dbYwVlKehTHfasK99FR6qyef5TfCKejXzPmXI0lv6nXefIx2k390icQNlU4sI7lVpl+Gruo73Bo9D
	903O09CkO21ImpUM5VqWNqP6LJuVm0YLMSVjhkvxD6cUUD90mYsQRQF3KvboFoHKPBHKdmuih28Pw
	muU6HWHAIly0eOvI7DBbOlFpazdjj85mOacT3lS3+918qDLiilROAbJdSNxdkLYKx1OY9e2sc7vnz
	tI0mAZQoOrkU/05MfQ0yJkYcgzbvg+QGKEk5v1iPTF2yErskYA3aP/iyP9aa6K0x/w1FT4QnPgtUy
	tGdJ/xVw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKWE-00000002slD-1lhn;
	Sat, 12 Dec 2026 10:39:59 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKW3-00000002sgj-2ppk
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 10:39:57 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1211046f8f.0
        for <linux-amlogic@lists.infradead.org>; Sat, 12 Dec 2026 02:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797071986; x=1797676786; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pl1HOzhxeiCGk5pkdGb0E9k20ikYDODOtxH3zWt8KJE=;
        b=VWxwbeiXMyw0dpvdNMmQfHz+tKpgBvwLjPNXKBfYpw76sw2ZKxs9gOOQng0iIFJx8l
         ewnio7RjG9IKUZjMHAaCirfN9pl+Rl4qnYybqdU6STsN85RYLs+rnKZUaap4L/i8xJed
         3KZBL+huavd630gHPb8g1cj6drG8j+ZgSzDuR+NoYzmj2Wm8yZRVeW0CRktKvCVzZ/JR
         whqFJMZeMSsLnDJDqIk2oUTFnZWiUePRFpSfmpBaUoExfmcS3BTkhcIKDId/cZVwjSZB
         KgvVr/bTSGKUHzl+EoOAhsxpRITH3619/S5YMemhb08TeKZjVmVDhW8TZDNX24n4IkS0
         Ihuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071986; x=1797676786;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pl1HOzhxeiCGk5pkdGb0E9k20ikYDODOtxH3zWt8KJE=;
        b=pBNT80VPyUBB9qclj6uYZxFPx7jGTpR/M5464SemSUGVbQrRGnEF54BItGX7ORINU1
         UidobYPrKqtSuR5Lgge6+7kxQ8S57m3lfgWD9cIBwgJgHgE4ZSTmIwWbw51yLLq2xi1L
         M+OaBHI0rnaWyy/uY8C2SPnX0apb1G/si3UrjtfnZtWxl+Wfun6zhkYrRwtTiHdvgZJp
         6I/FtHU8MaaEWrW1RVQ0Ij1Rxk26zkmbhteTDSFfasbAv9UUR6jdNiFy1hfgxtzfPmTk
         YieuyUIzxaddcP/7yYKldWzJGS6U8Uosxr0FOfFztI+jbziNmbba3gvurZgUQe8LBUZY
         AmlQ==
X-Forwarded-Encrypted: i=1; AL+hErGHByi5VgqtxyPWG1yDHPbXPaeu+EiKN43eYJr8FjzLjaVi65rMJM7WpRlvmb8y4Ov3pdnrJUHJW5oy1DUB@lists.infradead.org
X-Gm-Message-State: AB4q+uH1F190KJKbjw7Faxvvm6Q/SuTfN/wN2xrEV14+pmXgJWfXSXkF
	8JVz32fJfhyvib0tZ8up6bruvjY1tvXu4N56meM8iiYshSN5sL+jlCaQoZ5w4R7nw38=
X-Gm-Gg: AZFdTZdlzhVJKchH7detZBwO4ZF2RYnc1YL2n5V8jcj/NqPakkou+xN4KC2W9PfS1iL
	QF1K6uRqfYTA8vCZPKaNxPK+kMMHhZzguFJ48/5KMmSTPc23V0mpTw73JOydLEir+332X/lrFsz
	K+2jtZ+IlbPRZYnkCDdPUP9EYEZa4crpuGT7mgAgIUL6UwziG5Q/QuOE++vhYm0DmFWE/HunMhw
	mzKIK9l+GP2AZX2ORWWJxTDtkPHYtdfMwu5YM0UIk76gOxdZnpLB/qGVnOAoFLKRehuhHJ5+swu
	84FRNDoksiFzU11mJuK55gC+4FlPaks2fJxFQVvTPz5k9t/5DZL8Hh9uG7RPLzdqgVgAX5PfXmk
	Fno0SdmuaxVmqKAFXTvclKgmpSciQU475heryZqOr96kvXax4sRHP6Wk8LfCsWaYv3GMGNBl+DB
	kdwoHXMudFF6vmHOBz2LV/tB0bmZqXDfiMbl7oLGG1qQtakmGOVGZhAsT0CAyXEY37Nmt/aPtsc
	zxHVQQaGnzTAX+DQP16wrx7k2EqtmfkGpFZmoVSYBWfJqy6HUMKJZF5ZwjJYh37aU6g3lb2BKfV
	dC3LBAXVZ1dLI5rAnD3Xcjxpstc3kCPzLH2sF6kukklaQZIKoMhPdOfMPT46cciMvCz+vJhUqRT
	Hv+9XzKdooe4QEhBKSAVjYZaGABPi0Q==
X-Received: by 2002:a5d:5850:0:b0:48e:88e2:fe6a with SMTP id ffacd0b85a97d-4e4e8475487mr2575074f8f.49.1797071985515;
        Sat, 12 Dec 2026 02:39:45 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:8882:314d:f46e:10bb? ([2a01:e0a:106d:1080:8882:314d:f46e:10bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290babcsm11117811f8f.45.2026.12.12.02.39.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:39:45 -0800 (PST)
Message-ID: <9c62343a-de1a-4aaa-84a6-b9b71da1ae09@linaro.org>
Date: Sat, 12 Dec 2026 11:39:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 4/9] usb: host: xhci-plat: add Amlogic T7 support
To: Lucas Tanure <tanure@linux.com>, Kevin Hilman <khilman@baylibre.com>,
 Vinod Koul <vkoul@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Manivannan Sadhasivam <mani@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212103055.170862-1-tanure@linux.com>
 <20261212103055.170862-5-tanure@linux.com>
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
In-Reply-To: <20261212103055.170862-5-tanure@linux.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023947_829030_B27503BF 
X-CRM114-Status: GOOD (  15.41  )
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

On 12/12/26 11:30, Lucas Tanure wrote:
> The USB controller of the Amlogic T7 reports 64-bit addressing but uses
> only the lower 32 bits of each address. On a board with more than 4GB
> of RAM the command and event rings can be placed above 4GB. The
> controller then reads from the wrong place and never answers. A plugged
> device is not detected, and the only message is "Error while assigning
> device slot ID: Command Aborted".
> 
> Only the host role of the controller is supported.
> 
> Signed-off-by: Lucas Tanure <tanure@linux.com>
> ---
>   drivers/usb/host/xhci-plat.c | 7 +++++++
>   1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
> index 94ab45c10c16..4a5065193e39 100644
> --- a/drivers/usb/host/xhci-plat.c
> +++ b/drivers/usb/host/xhci-plat.c
> @@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
>   	.quirks = XHCI_RESET_ON_RESUME,
>   };
>   
> +static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
> +	.quirks = XHCI_NO_64BIT_SUPPORT,
> +};
> +
>   static const struct xhci_plat_priv xhci_plat_brcm = {
>   	.quirks = XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
>   };
> @@ -148,6 +152,9 @@ static const struct of_device_id usb_xhci_of_match[] = {
>   	}, {
>   		.compatible = "brcm,bcm7445-xhci",
>   		.data = &xhci_plat_brcm,
> +	}, {
> +		.compatible = "amlogic,t7-usb",
> +		.data = &xhci_plat_amlogic_t7,
>   	},
>   	{},
>   };

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
