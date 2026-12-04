Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAE9606A32C
	for <linux-amlogic@archiver.kernel.org>; Fri,  4 Dec 2026 08:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wWJYLQc8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PPdDh4a/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:From:MIME-Version:Date:
	Message-ID:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2rDNBQ3Be8cwqpy3O2QHugYOdHxMS0oD2rmmtjg59Oo=; b=wWJYLQc80w8kEFB61Y96XWP8A/
	JqTRCM4TI8i3LCYyTdhxeejJc8Z/Vpe5kbuOz2wVPF6jIez+mJLPvKYZDGd7oZJmTvS6HhUrWa9lG
	AavCSJnMlkHXO8DIhHXs7Azpd/iZGt/AZ90pjPbRR5vogpbzcN217xzT53FaD7zxYvBnVNIWGZkUw
	/W4SKZxDkUOwJMGXmlgCh9yeu4Akh8WVB9qHVaVqQ9pz2P/5o1PiGfmVwS52oDfTe/kQTYzbB9+RR
	OJ9+Kuign3ESWvVWkAy9Hh4psDAlmjWa1V1q1Z+YeRb+QUrqoded5r/60dXiXXrcAWVBEkwz1rbuV
	SND7PyMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOX6-0000000H5o0-1TUV;
	Fri, 04 Dec 2026 08:20:44 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOX3-0000000H5mg-2HAX
	for linux-amlogic@lists.infradead.org;
	Fri, 04 Dec 2026 08:20:44 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4a32576da88so348150f8f.3
        for <linux-amlogic@lists.infradead.org>; Fri, 04 Dec 2026 00:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796372439; x=1796977239; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:organization:autocrypt
         :content-language:cc:to:reply-to:subject:from:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q3CvazDQlm+MoR5EaNpn62UNgSVt7XTEwJyjShv7gLM=;
        b=PPdDh4a/qsF0eTwFS7Ec5rZwBdbtCDnmQXrWZ7z1vn6DyG10QN62tt4aLP491UdiCd
         km9JuQWqXxAjWJykPHLmclrAOI/VbV3T8cE9lFDzcCz+lwm0ozQDlVAoZDzyeuRqG6ho
         NZWZce21UF2Q8bxn2aQPznFdrTzd3P+6R+RH8oxPr++feeTm3MwCou9mDtpDHLhlLTl8
         IkuT4bPau2yKTu5JtaPgZHfeSnhcDwKavdRM97GL4f/8cDd9BTm/iFLkv19O5SxmY94L
         lO4wa/ud7FBmkxvkAMQjvVK1mocQ5jr9KUXoj9YIcxyjQnxIdRRhaJ1SKoo/v8ZwDE4R
         yAYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372439; x=1796977239;
        h=content-transfer-encoding:content-type:organization:autocrypt
         :content-language:cc:to:reply-to:subject:from:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q3CvazDQlm+MoR5EaNpn62UNgSVt7XTEwJyjShv7gLM=;
        b=wFLWHBbzXi2STvZ0Nw9Jalz8M1MzS0V5tpjyay82D5S74Hml8HI77HTh1LoiAAwtpn
         Yb7cqN1hy9Q6Taog8c6HKCshOXnNG4icqs5O9f/SJVR3soOrElXLuWVAKqUgire8Xtxo
         IOpe3jM5FhUArIEE6x4YNhb/vdACmot+lFtrjQZpxFMitY4IXufJMNyy7mT8vReQTiXC
         Q38AOn/0sk0WMfEUaPyYTav6zSAwEqLKGIWYAD8asgBbk1qtnhYeDwpLvdRM2XwPqvcv
         UeZuvBZTaB+Kyd3vpfnJDgsSje/oa4ns0ffMWZT6nQytkavBV+OGq0S/kXY6rqH3v0R1
         sIwQ==
X-Gm-Message-State: APuU4Z8PlXZRCE/m/twfkXu60x23DLCp752jKOSvapcriB5urqmW7z/0
	ZHElVzPHVpcrkBm63RREqhL0o4qaw7PTvHj00eleR+EeRy6SSw5XjCm3y3rsDalndyY=
X-Gm-Gg: AZFdTZes8/fXxNuvrjbjS3Mvt5hIerK7c9cJFJiOu8lb1OaHUi+X6Y7dZVtiNRsIZ+5
	cgbRl+4K9lK+APfaHuSQs6XSXBRqRQugsxJERNP4z23hrQJGJCIC8GQTfESwtSYGM+jqRqOneIE
	VhWifoxzJOibGBoNSnF0QDZY3u8hNgGldbtKIIfex11PcD6Swsfz0xcfKqHk7FrpNlBTjM7nYRt
	djRc7WsDbzHJPeyiHavWk1IoWXvTjF7jHVszcRpqGYvPv/67+hMpS1JDg6+JjTFSrxrOJ7zfPnB
	IFzrGKmk7C9HuRNAgwQ2m3Py0bSlTkjBYgofH46CTeWWr2mIt+XyAwewDXT1PR2jKjJVNFIcFvW
	Tw3VqKFZA1/j7uYSisBe5oJn6qwQgAK/DUDO8/82+q8TGdWXNBI91GU24tvgm1im/Yogez6pIo1
	HQ3PI+mrqEn0VnZVVnP7db7d867Frxlv175HWHpjAsN/NEzF1U+ekOJwYwxu7Kow5NzLc1bKf7t
	I9x4E5rMGlVcqNsaU/3DPVGwKpSwatsP3tSX4/aiZ3+avQsT84PIu6WWhS+O6TdlYJsGFPcGZva
	xIi1Lh6YgwxfwrO1EJ0qdKgGRSOdzbU7K9TuiBgHzbLRqMNbQkkuiPmiSHTEJ93X/bw7ggbft7O
	SL1a8BSI=
X-Received: by 2002:a05:600c:3ac5:b0:4a6:44b:2593 with SMTP id 5b1f17b1804b1-4bbeb8fa34dmr18609845e9.29.1796372439459;
        Fri, 04 Dec 2026 00:20:39 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:493e:6a41:27d9:9f19? ([2a01:e0a:106d:1080:493e:6a41:27d9:9f19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6fb7casm21874845e9.4.2026.12.04.00.20.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 00:20:39 -0800 (PST)
Message-ID: <beb42add-31de-4391-8a3c-572576942979@linaro.org>
Date: Fri, 4 Dec 2026 09:20:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [GIT PULL] Amlogic drivers updates for v7.5
To: soc@kernel.org, arm@kernel.org
Cc: linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org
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
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_002041_609919_08A7E53E 
X-CRM114-Status: UNSURE (   6.52  )
X-CRM114-Notice: Please train this message.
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
	INCLUDES_PATCH,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Here's drivers updates for Amlogic SoCs for v7.5, single fix for clk-measure
and support loading the video decoder firmware via the secure monitor for the
upcoming stateless video decoder driver.

Thanks,
Neil

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

   Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

   https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git tags/amlogic-drivers-for-v7.5

for you to fetch changes up to e2165b989db0ec9077201870610b7e15cba74f8d:

   soc: amlogic: clk-measure: Fix AXG HIFI PLL name (2026-12-03 20:40:47 +0100)

----------------------------------------------------------------
Amlogic Drivers for v7.5:
- secure-monitor: add video firmware loading for the new stateless video driver
- clk-measure: Fix AXG HIFI PLL name

----------------------------------------------------------------
Jian Hu (1):
       soc: amlogic: clk-measure: Fix AXG HIFI PLL name

Zhentao Guo (2):
       firmware: meson: sm: video firmware loading via secure monitor
       firmware: meson: sm: Add video firmware loading SMC call

  drivers/firmware/meson/meson_sm.c       | 1 +
  drivers/soc/amlogic/meson-clk-measure.c | 2 +-
  include/linux/firmware/meson/meson_sm.h | 1 +
  3 files changed, 3 insertions(+), 1 deletion(-)

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
