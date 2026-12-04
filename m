Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40F2606A322
	for <linux-amlogic@archiver.kernel.org>; Fri,  4 Dec 2026 08:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CQ8/Ls1L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LiJQAQIj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rUlXAazqfzHuz7Q0L/39gn9t1Uxalg+3UAUSAtxaIb4=; b=CQ8/Ls1L5rNAT0/VP0D80b+GaJ
	WTl/jwYuMT6k9Ftpr85QjrmytpXKz5pJ1hnXAT4Pu0tI4GkLZ5yGBiRt7lNpVngwFGcAqPFEusg6P
	QHM4aHkly/pdPrQlpuwakQQWvX+Jz/5WTSigLc1ev9Ngk7TzXqI334eMw5+qVfamssEfKvBUyY9MO
	LNex/Mcrecv9kd2TP+gyq+qTx7hgNxORD99tInADcLKCtmZANfH/7XdpddVIbQE/TMKRm32MEfWQv
	kIyqB5v4OLRO4nYVgFyPDiqftcHqzCKf7yakj4BZ/z30ANVIzW2MYdTTlbDO1o7Pg5QkAfVAlzsM7
	nwhGtVmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOSr-0000000H4u7-4Ad7;
	Fri, 04 Dec 2026 08:16:21 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOSl-0000000H4rR-3pek
	for linux-amlogic@lists.infradead.org;
	Fri, 04 Dec 2026 08:16:20 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-49412eb1474so213200f8f.3
        for <linux-amlogic@lists.infradead.org>; Fri, 04 Dec 2026 00:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796372174; x=1796976974; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQVS/FqBXkjq5FNvs6mKebK/5Bai03u/TXRC8m96Vw0=;
        b=LiJQAQIj9mj5HxtmwothENkpO18wM6dfTfXc9tjWL0NQDERT8AzFSjiXRYNKHyNA2c
         53whsZhnFhBOO2EuF8SvTIkLWpb76LDOkrlgY97ojTPPdn+rIfIuEG3/K9n+4XtlLGZm
         8nmgKvfgyFpvBuIqb/5enTMqA52C4YkeYyBbF8VCH0ZqITvuomJ7sCr44ldBZV1AUHDm
         f5igHl5MYKWJo3KK6KLGZFaGO02YzFvI9CodVLp291mpbYSIZZsddk5JxS+BYnVTfea0
         I8jV1ocavfR7xA2o/G8DcUbnStVLmU2NU/TQitsjNwHNmh/0XW2Z7TdDRmkQonbq+s+b
         ViGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372174; x=1796976974;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQVS/FqBXkjq5FNvs6mKebK/5Bai03u/TXRC8m96Vw0=;
        b=qPnbC2rtnBbN64uIBj/FeOqDnuCX4x1kdfI539sNXigQO2gYBbR/tc+qkzysIlo80V
         zl8S8oWOBNfgjZs/CMtAhOzDlD3fxW62HDBkOwFl+O81SGWXS06bb2LwhF1waTZ4mxgK
         4M8hRHJzJy8ixQzrWJd0GGWVIc4kEVNjLKjAIBjfI/fnN/V8UMvdmbYSyuBNK0oCO+Cs
         EBgLx7h5YP1dqNFfLmee7E6e4AhLXpcAFqOTAeRUpaSWO+iPhY/8GHvRUP5p9LlnUl2b
         nQD0woYl4HxyCoV8BX9KK+fCC3icr3oNgccC4DOm3h67dIQiPQ1o0BgpsUOCexg+/dMS
         k++w==
X-Forwarded-Encrypted: i=1; AL+hErHF10cWJl/aHugcci19PmNTTUKCtkfQf1j+ivgXFxoebE59AnzZnyaqPKTpqsNOq/n4ioE528HIJphWViV1@lists.infradead.org
X-Gm-Message-State: APuU4Z+6UQB/CvDLTc1Y0BfBrZxfGLBgOfWIODKiCEE5gHNqinGYsAmC
	73VVR/AMs2Ksx6rQtLQaNvLusuH9OkUFXVqE/RRHrX6LdsliEsJZRBj2I7CWFy7ZZNg=
X-Gm-Gg: AZFdTZeJt5Kgp0pjQ5B7paLb4M5kYN7061kGb4m9Bra/s0pE3s5m2sgrNtqGxkbJQqv
	8dvF8xGrZ0dmImEQOhr6g5iEDItupA7KrxH8DS2HWDTruo2YdR7047f3gMef4Z5n3P2/YiQrR/Y
	+45GhepOpjbK1qqKMXKWUJnT/AGUJ/nIc5APvaAwkT+7IxvbBg5OaQHX4HLZkPEc1671XAdtlFw
	iBB0jDFOYeAYX3GhQmCeec4qVnqOhtumcEQW9oSnyF5ibFTllHSQ/XZkXBSw2Y3dQMkrwFG8Yk7
	O1kRGwSlQm9QE0IoMamaadiJdlNi0S/b/Kh0q6jY1EqDgl0rxtWHtxb+ACjqQBUd13cAUlJZSMZ
	NrJNzITUU+qwm9ZroBnE7s2QJ4ZU4XxrLVdSSRlJYzpytXuYRCr+0VaPAYhGXGwrhNYvxfMYQmV
	A7mgWotKE7aAp/I0H8+HNOEH92e04X46nBWsCFl+wICWzjf1cielA6UUTGz9vJxGxOGSRVOGOxh
	Y5b0dePMQwE1w14oM7ag79tR4uVNxycntTnpCsQnA3H2aCKZGarI/v1jp11Od/IRUTiL3WG9HP/
	digMeYiJ2MOnJ67F7hJwlDf9s1rrXbIQREkeJzGwt2Sq4yo2HzTWG6i7CrLwL/nrIjCIhKYhDYS
	tHsO5sic=
X-Received: by 2002:a05:6000:18a4:b0:48f:bcbf:26fc with SMTP id ffacd0b85a97d-4d1ecced498mr2391837f8f.53.1796372173636;
        Fri, 04 Dec 2026 00:16:13 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:493e:6a41:27d9:9f19? ([2a01:e0a:106d:1080:493e:6a41:27d9:9f19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2e8886eb1sm692694f8f.1.2026.12.04.00.16.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:16:13 -0800 (PST)
Message-ID: <4c2d9ea3-e083-4492-8136-c1128424e6b9@linaro.org>
Date: Fri, 4 Dec 2026 09:16:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH] pmdomain: amlogic: meson-ee-pwrc: Power up all SM1 NNA
 memory
To: Daniel Drake <ddrake@baylibre.com>, Ulf Hansson <ulfh@kernel.org>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org
References: <20261203-vim3l-npu-pmdomain-v1-1-a84e7b2c567e@baylibre.com>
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
In-Reply-To: <20261203-vim3l-npu-pmdomain-v1-1-a84e7b2c567e@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_001615_982987_1226793A 
X-CRM114-Status: GOOD (  15.52  )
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 22:46, Daniel Drake wrote:
> With only the lower 8 bits of the HHI_NANOQ_MEM_PD registers being used
> to control NPU SRAM power, most of the SRAM was left powered down, and
> jobs on the NPU would never complete.
> 
> Assign all 32 bits here, matching the khadas-vims-5.15.y vendor kernel,
> and also matching G12A since commit b131329b9bfb ("pmdomain: amlogic:
> Fix mask for the second NNA mem PD domain"). NPU jobs on the Khadas
> VIM3L can now run to completion.
> 
> Link: https://github.com/khadas/linux/commit/26880f8932f5a03fce5481ddda29b2ec7ef45c1d
> Signed-off-by: Daniel Drake <ddrake@baylibre.com>
> ---
>   drivers/pmdomain/amlogic/meson-ee-pwrc.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/pmdomain/amlogic/meson-ee-pwrc.c b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> index 338f70d77bf0..7560603cab4c 100644
> --- a/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> +++ b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> @@ -199,8 +199,8 @@ static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_vpu[] = {
>   };
>   
>   static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_nna[] = {
> -	{ HHI_NANOQ_MEM_PD_REG0, 0xff },
> -	{ HHI_NANOQ_MEM_PD_REG1, 0xff },
> +	{ HHI_NANOQ_MEM_PD_REG0, GENMASK(31, 0) },
> +	{ HHI_NANOQ_MEM_PD_REG1, GENMASK(31, 0) },
>   };
>   
>   static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_usb[] = {
> 
> ---
> base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
> change-id: 20261203-vim3l-npu-pmdomain-dd27e997791b
> 
> Best regards,

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
