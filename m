Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A12606A336
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 14:57:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=imasRTkp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iVfDsJCx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uISEwGniOBDYiOfywp4gHnbWSzCsnuXSSD7ob3VjrBc=; b=imasRTkpCWmvDcycOJkqhbhnoW
	Uc9pMoknf1WRLmmHJCeF1mBEXCK7+bRereFJAx3y+bOqCP9UWnTttMGqlx3BqIXOcBqi7Ea9VPe6C
	6lBPOKQ8T8ZcquZgo/NkHiUlIhAPL+524yGe4aDrZspdRuj84CIE5ZodEefxwL6KjjWit/weq+wZS
	1mdyPPicTOYKSMJ8LsyXQQLwcNWmS3YVDV+hWhLYcpfi4NBaoodDDQSHWLKOMmjIJMVm1TmS4jP/T
	sxDwmEiRHg6LyXh0tPkXhapA2TZgwQq4S7u5bpgkS5h4vMSWzx0LBmPfO//xzZbiQWxgHVuOW2rY5
	7xl5PiZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfaZ-0000000FcPV-1rY2;
	Thu, 10 Dec 2026 14:57:43 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfaX-0000000FcOf-1Ofi
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 14:57:42 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso17645855e9.3
        for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 06:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796914659; x=1797519459; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G2ickzbvLNjnlHsyl/6inQrnL+Jifs2MYrz3LnD7c9E=;
        b=iVfDsJCxFDkIoAMZQ+XPHnYQV2tkVfjKOWv8NgNtmMlGxY69d9+7qV19+nWZmyUzJ+
         Oerf0ODvuY/keB2VFQlRUFHmwU+wF6KJ3FeWWjWgKOu9KEBNUD59z9IjqGDkE+MRZ74U
         5YqxAy9M9aQb4tjHf9oAOKG+TClEwMxHGS9jmJWo38u+eCRez+JhN/576VK6rBvznPEL
         VRl3g+LjDn0ESMPT1Epr5mMZmP+lieIUIxxMEAGFq9SwPhk9gbkUBp6ObH9rox+zfp38
         yW9hRG4Gs9zZYK/P0nJqZ4aXwCA3V/9BbJ5bWZGZg5Y+qwQKTuCBeP2UmOs9qnjOjevh
         CdvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914659; x=1797519459;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G2ickzbvLNjnlHsyl/6inQrnL+Jifs2MYrz3LnD7c9E=;
        b=mASwTnjcRNiJInFNWuSqamxbBevXKXcPFXzlcbXF/FMMqiaJMt2x805mcsmxlCRARQ
         bP+oK4x5G9UdiDD/oBOj0LH84S9QPcKK/okarzhisr6Gztzns06u3L0uruX/UPQNA9qk
         Or9gHxsoY879WQD10MjgiZipsWygKqPFDmexNP3yHk8LcLh7mNAlh+RzRkNHZUBDlUQe
         usdY82VcyIEDj8Rd8ffgVXGOu0YLwxvf3zDw+/wlcNjgIJWgr3LXihx0FsWeeDsibnLZ
         SEZgFaDH7tjdCYn6zoi/+JJxMs08b0nhFjlbYAgOAAasaaXnNzFuaoTSfV58466o1cHU
         B/dQ==
X-Forwarded-Encrypted: i=1; AL+hErH3/6NOujB7S58wbItKGAZII+c3ruFT7T51g2p5HiacrXwSLFfgDGhAa0wbbo4XiSJcNhXin4ZfNPrbEGWt@lists.infradead.org
X-Gm-Message-State: APuU4Z9VV7BNvDQDS0nFgrCRTAypqLS+qiqumdC8NMW/DY1z4jsXR7kc
	EtpctoKIwHC7uMi0pfyFxGt3G3+MXN7jvv5mEcl7UPoImOoWdUq5LZ6PcX6zIkhnZ3g=
X-Gm-Gg: AZFdTZeQ3koq7RlKQj1uIQfKz1ew6K5RbTamo+QYQRc9BXu8FTkLJ9HhV9tv0xBc3H8
	D7GF0N8OR7SsOu18B6qZjz6fnuoaPp3yJ2/ChhYq8NHRSBRHTUpkCYa6TiuVUeCX5mth29r3Usb
	RNOh3lCkE6a8i4RUX7Cn8G5PYjJCWZ5t0G0ORN5XZcZT/Ebr6BlJLh3hzptfh/cXXPgskBVY0R7
	96fZnPOtpfaQlOGfofOlh0v2wUXuWHVgdHa7Iu5Cg6ZLtlTmaa0okCrjk6tEA/pDPVp4706DuZO
	LBIxpknr74hWX1czGhWH/EFNUVL+db8e5GJERLro4PJkfc7MicKlOF945omQQdLyii3pPrPChRy
	pJBD5O/mBdPetDd47vnWeuTNSqE9IThbl+gHk1ybLuL5DtOOjvYBj6gQDe63g7fEOTVBwKYgywt
	2JVLzNLClm1Ua5YpFJ62b284cNpiKCsXb1KL5MlgkqxBQ1+8ogqWBo6XjGBMamEz95KedTLsoCi
	OM5mQTFH/qYPSGOsAQYAY5/SF77CumpYh91YRnQrvlE0VetJf+jZPuKERjjROIQDTeBfqTaycBm
	nM136BoxzkdtI1H/7OeXl34UOJnwJxoi4d6QzsemOPHUuSOyf8nyeHnQ3VlCPqYSV6OTy5edTi9
	l735o1yo09g==
X-Received: by 2002:a05:600c:515:b0:4bc:1525:74a7 with SMTP id 5b1f17b1804b1-4bc152574femr44673575e9.35.1796914658974;
        Thu, 10 Dec 2026 06:57:38 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:89c4:c895:3c9d:1268? ([2a01:e0a:106d:1080:89c4:c895:3c9d:1268])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm14553205f8f.54.2026.12.10.06.57.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:57:38 -0800 (PST)
Message-ID: <9e555ce2-9adf-414a-8e55-6695e0653e0b@linaro.org>
Date: Thu, 10 Dec 2026 15:57:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 0/3] Describe the Amlogic S7 clock controllers
To: Carlo Caione <ccaione@baylibre.com>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com>
 <axq9PXZ3MC1KNUsA@macbook.tail959722.ts.net>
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
In-Reply-To: <axq9PXZ3MC1KNUsA@macbook.tail959722.ts.net>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_065741_398682_EA7229F8 
X-CRM114-Status: GOOD (  11.90  )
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
X-Spam-Status: No, score=-6.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 15:56, Carlo Caione wrote:
> On Mon, Nov 23, 2026 at 10:20:44 +0100, Carlo Caione wrote:
>> The S7 clocks come from the firmware, over SCMI, and from the PLL and
>> peripherals clock controllers. Add the SCMI node and the two clock
>> controllers to the S7 device tree.
>>
>> This series depends on the S7 clock controllers series [1], which adds
>> the bindings and clock IDs used here. Jerome applied it to clk-amlogic.
>>
>> [1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/
> 
> Hey Neil,
> I'm going to push a V2 of this series because I need to fix something
> that just came up while working on a platform derived from S7. So feel
> free to skip this V1 and just go straight to V2 (submitting that right
> away).

Ok sure, no problem,

Thansk
Neil

> 
> Cheers,
> 
> --
> Carlo Caione
>   


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
