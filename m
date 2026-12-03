Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01F76606A322
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 21:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mcSMEqCV;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GAKwaXOt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3UiIK74Lq0jzsSU3iE2HSz2hyPETlsmXJIOPJjRDrck=; b=mcSMEqCVyvxXxHqxh0xQdrBLB2
	n5As1COIzpgq8nUYd4VqPrm19kSrPaiByy9c3/5Riee3xLvBCqUZZWavG6PvRWHWGu0Q7k9fiPZSX
	VEzcsGh3fvyG/rQxHmiKJ2CUujMc0sO6Zl21JREsHUPiBUDt/lG0CgtuKo6ZPbE5qYG4lxPukgeeM
	qMy2m1ofZ8hHIK7wKDkjmPx8TN9uFKZMlUWfFCToc8HHamovVU2NtjsLmqE94NuJkXvrSeeUq0Yel
	PcfN1EXqG3d0OaYZSdRe8uZhpBFxC32HA7Wt8UIvZhZxWnHt+N8yoGVMupig/ilndBYRFmu+AYtqK
	TMKCtBYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCdV-0000000Fq3h-3rA0;
	Thu, 03 Dec 2026 19:38:33 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCdS-0000000Fq2k-02BY
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:38:31 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so1004955e9.2
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 11:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796326708; x=1796931508; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K7S+h4FnnCCA+O6dhFxA7ssjqo5kc3GFoMsw60odNjc=;
        b=GAKwaXOtfQXMCxRU/TtbfATAVcm/tBBeEmr/YS1yH55xcrIYOeyeBA4Ui3ox2gQpqD
         1f7Uc/oW7D8X6r6F7JGiiFZKlfQn/LHw9OWW5TaXfleRjAkBYAsOG0n0+rjQhBKf/Uoj
         B0IX8eJ9YXeGQOKlXrjvYGrTf04/iGFYUUG/Fac8SuzTypPKxTyZy8vWTGDSn8B6b/ds
         WowbhBBkriXtJUhYV0TfWIo7tZsJy+/Gd3dT5i6WZD7QA85gprWpEmW6fFTym/0qWKoI
         I5zkhlmliqg2ZwJCS0Bs4TiaQ3Z8zH7OOwrCK4fGrHffyCPS9Qq90YX3rjbBM+2lSkSC
         /1Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326708; x=1796931508;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K7S+h4FnnCCA+O6dhFxA7ssjqo5kc3GFoMsw60odNjc=;
        b=gS4fwVISt7QHrC8pSeyNjxGy08c3PZYMZgX1f/3pHL7zLcjw1OJPUkGf2Nk559PDJl
         3csl0n477PElHFfzQqITA8ns1xjrIVzcJ7RTXQh/ghfzCzzvwHSYc26FXkKhuw966PXT
         u26gtZfZ4MLfF9p/FVIfE+duyNspRyszIzN9ISzRTtEX2mBQZyIX9AbDZO8y05AAzg21
         CVxCY60UVCoJADmXpTmjHKMJXCbdQWDR2NCBQLbwFZnJPIRK9ErWLIv+o78QtIqJuz9q
         OqYO6lyvsVDqssNSswgDXQeR4kH7+Adk3KAjHBcmB4IjvVmsV27953moIM94E+ipHHl2
         xiwA==
X-Forwarded-Encrypted: i=1; AL+hErFkHlvjdpYVlS9HFt2dVtFeg4RLc3kScALhNGKpCWbP2Hd800SOVUh27lX8YJrH1WUuaEC9Jl4h40eHWZI2@lists.infradead.org
X-Gm-Message-State: APuU4Z/FKQo7YRzpIeK0dSTyrSapUoLa1+UX3gx/WFkv4OWdCtEViRMl
	HwLZXOJXBDy2cXGpoXT6YUMu74ZgvL1lgpK9FercKWCOkr1mMGLtX79IulnL2QRq4qk=
X-Gm-Gg: AZFdTZdp7yyR9S64BoB4rb08tum2pPAIiJCzl0mqV6+5ku1eWQJ9Eu2+8bqTtyAQfXr
	fMSRhwZNhMvmB9qs4fZOlk0nxiv2To18/i3AuE5ZDXcnlDpHdznwx21mQ6RGcS1YNDWX8avpquY
	2DtSRDnpPUsMxdtwTc51NE1ovTHi4g0TDWqpVabgh/hxPGQgec9mFMayQDcL2sROu/VHdfQRaJi
	PuD/p7hPFxLkIoZUjXTq0u+Eszb0xuBrCtDifnlnF/JXBS8S+gkOqHhJkpR/taRhHnznzyEz1dj
	ZOlMGpAWVOzAFBnQ9c+ObZHjz6m/MWWxcgA0CRFuoyOig3UibKayvkOxw/lJvg9YAwEZNp35et2
	YOCRWZl15IwyLsmEhKNSIOB18LaiiMIOKX2npZ7/DiBLo6IvSjD2wCcu17njf59qgADNEsswHWs
	WBZTVnXrK+AidcjQjJz/f2aLJ6fBGCMiR7612DDUMg5ucuDAkD30Y42Y1wg8xzSmHDAcpeUcARl
	qg3mvPiTr/FZL8kLPAZbwapPqo4Py7KLnrwYr92iz6SNQ6+WCd2++DfIm4aOxJk4gNZEqyVdRI5
	H6NOrbzthF0cBGAAo0hml3/J90TTxGjMCW85GIdHEgdZ+iiztyNP0k1kf4EvPZ8yr7RPVjhmr5D
	sqJtFyB3UHdVqPlz0QazUPsNv9Kiicw==
X-Received: by 2002:a05:600c:1389:b0:4bb:7347:d5c0 with SMTP id 5b1f17b1804b1-4bb88826937mr840074985e9.9.1796326707926;
        Thu, 03 Dec 2026 11:38:27 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0a642asm214885e9.0.2026.12.03.11.38.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:38:27 -0800 (PST)
Message-ID: <f6fd5020-f64f-484b-a922-e8ff207c3626@linaro.org>
Date: Thu, 3 Dec 2026 20:38:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 0/9] drm/meson: add a second RGB plane on G12A
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter <simona.vetter@ffwll.ch>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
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
In-Reply-To: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_113830_081267_58035A4B 
X-CRM114-Status: GOOD (  14.81  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 20:21, Guillaume La Roque wrote:
> VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
> G12B and SM1.
> 
> OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
> Scaling, AFBC and interlaced output are not supported.
> 
> Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
> framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
> and devices-only suspend/resume also pass. A green 100x100 OSD2 plane at
> (1000,600) was checked against a border drawn by the primary plane.
> 
> Runtime testing is limited to VIM3 (G12B); G12A and SM1 are untested.
> 
> Based on v7.4-rc4. Built for arm64 with Clang and W=1.
> 
> ---
> Changes in v2:
> - Address Neil's comments and add his Reviewed-by tags.
> - Keep the AFBC preparation in the OSD2 patch.
> - Lock the legacy CRTC disable path against the IRQ.
> - Split out the OSD1 pending-update fix, which also applies to older SoCs.
> - Bypass the OSD2 RGB-to-YUV matrix on DSI.
> - Flush OSD2 only when its plane is part of the atomic commit.
> - Document the DIN0/DIN3 bypass paths and check an offset overlay on VIM3.
> - Link to v1: https://patch.msgid.link/20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com
> 
> ---
> Guillaume La Roque (9):
>        drm/meson: honor framebuffer offsets for the primary plane
>        drm/meson: isolate primary plane scaler setup
>        drm/meson: keep RGB scanout state per OSD
>        drm/meson: parameterize the G12A OSD color matrix setup
>        drm/meson: handle primary plane zpos allocation failure
>        drm/meson: select RGB plane registers by OSD index
>        drm/meson: serialize OSD state updates with the IRQ
>        drm/meson: clear pending primary updates while disabled
>        drm/meson: add a linear RGB overlay on G12A OSD2
> 
>   drivers/gpu/drm/meson/meson_crtc.c        | 143 ++++++++---
>   drivers/gpu/drm/meson/meson_drv.c         |  25 +-
>   drivers/gpu/drm/meson/meson_drv.h         |  45 +++-
>   drivers/gpu/drm/meson/meson_encoder_dsi.c |   2 +
>   drivers/gpu/drm/meson/meson_osd_afbcd.c   |  36 +--
>   drivers/gpu/drm/meson/meson_plane.c       | 409 +++++++++++++++++++-----------
>   drivers/gpu/drm/meson/meson_plane.h       |   2 +-
>   drivers/gpu/drm/meson/meson_registers.h   |   5 +
>   drivers/gpu/drm/meson/meson_viu.c         |  52 ++--
>   9 files changed, 481 insertions(+), 238 deletions(-)
> ---
> base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
> base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
> change-id: 20261124-meson-g12a-osd2-24b18a3c10c8
> 
> Best regards,
> --
> Guillaume La Roque <glaroque@baylibre.com>

Please rebase on drm-misc-next

Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
