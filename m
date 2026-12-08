Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A675606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue,  8 Dec 2026 16:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2CHdQn5h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hRjz+Mdh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cACp+L1iK7oyobIdROeBrkylT0oaF2RT5Owjpo2+iec=; b=2CHdQn5hSI48lXn85TSFkA4alx
	hoBUwDYxzmXAxhLNgGawKJ7zAdYKFzYn8MkeyjtyXFUNA404gO2g9k/dMIRViI/za24o+EXtP7WuK
	lZd1RLy/1vxC2uOoTiS+wQgpCmUHgdwx90OwiLRad6DOb3iv+WeZnSf/+s9waRODFZCGevpS54OZm
	RjNOdFTCVdl1KCEBFSuJG7Nl9/ZGsyNTkPvtt5HHf/55AeJBiCR6Efv02uzOwvlyi29TIRWjoeH+X
	J1UB0/7UDtcmvzw/7wGfpUU6Osoi6zesMyAoE940f8/+zMG+tapf2YiZ3heKWH9OLz9YNad+Aad3n
	VmzhAmyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay3N-00000009bTF-06Di;
	Tue, 08 Dec 2026 16:28:33 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xay3K-00000009bRs-0Bm6
	for linux-amlogic@lists.infradead.org;
	Tue, 08 Dec 2026 16:28:32 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso30590055e9.2
        for <linux-amlogic@lists.infradead.org>; Tue, 08 Dec 2026 08:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796747307; x=1797352107; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YJkNem53eeBF1zKjsazoYRfJm/vrjnh+FSBgrtejm6E=;
        b=hRjz+MdhAnOxATJaJy18YIAS8wNKBRsTSfBWSKP8pZ/sOAPLoDvpFYlcQn/F8oX6dh
         AcDp2KqU2zT8pglHi87zRBwskBRxaYbQoIFnO/WwUtye+AaEE2RSY/6iswR+t3f4hemn
         jOsXjEYHsI7TEwmVUWOfZQke+gIj+hlvp5h2lOmfc1RyV2Lc0T+0pPO/dbLkuIUmEIHM
         miH8oWPEcQ0H9OgaxAR2ObRjXPGrigDUrjzrbRX9kuP3LY+GhW06eewNgnKN32qH+vW0
         l4MaeMpgUOPgSu23daFa0jCQMeBJnN7xkWXJyF//d+BTtTgY6O20HGnfdua0JIGzBXzw
         0+WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747307; x=1797352107;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YJkNem53eeBF1zKjsazoYRfJm/vrjnh+FSBgrtejm6E=;
        b=bTjfaMEPtoPjziGEy8+v/mXXvJTOH8QpPPxygD2Ce4+nxBzEXL/PgIhcugE6wOnHRR
         LjgEu3yglBmW1jkD7eA7knMogN1EUcsTWt61w8bTkAERD38Be1/nMuyeagMoKi5My5gR
         BCRclSqbwbn7I/7tem+PKLP4U7FaxeM9hbfrExQQ3J2FH2rbYRc7jXJPRaTMHM79YZeJ
         GeTle5UR31v6pl6y/ZrNLexLO8PgPijcNORRuORAfywiShXKQ/nyVsBkJpFa3IxbYFHh
         HCwqWWKgEKW/uNSf7WxtIfKoDi7jUrnGVVUlFWzIaZjkFP+sMWAUpgu0ytDvMHTuS5Bk
         DywQ==
X-Forwarded-Encrypted: i=1; AL+hErEslIVGKVALVVbKE6vp9/5r4J4BDCz3+Ng/hkv2K8Llr1V2SjGdlPl0/0xIKX4FNopBiyefyfWnIZX10ZRe@lists.infradead.org
X-Gm-Message-State: APuU4Z92cE76hSz8JUGKnUKcWFj8GSuevzkAJlXlcp4UqesgG5DsArBA
	FlcOWdk07kGSaZBpeeS3N79DPU0vpjTJUiDmAWqtVM0Dw6oboGO8bP7u6r+gHKM64/4=
X-Gm-Gg: AZFdTZcZZBfqVdSccog78xFCmqIGZ4/cRsI99M8OgFdSvQvSyxhuTOs3r2AXhIDdZhB
	ZJoZurPHls/GAX8398MvjqnB50mBLQJ/kXqvGcg+WLRC4aCBT5DmuLI28mWt4ejaMHnc9MUsDRF
	4No0//9TC76k08mg9bTdsMgUJh0qu+EG9+ajuj77B/aEFjsUZ5p7REW9L2AepOsmSSCw3WSbfHl
	QQZQNg9Ap9SUHublNZv9qfNna4wv7RKElDllABjtZ0bE1XfgpbpVqYt+5UaHSzptd3CrzpziVBp
	bG2Lb4W23k64EuqE4mFFkv2y7cLeQ5Zh2W4pb2sxjFbSzbYN7QmYNJh8p0mXPAHZ9O8j7ELgF/i
	C35rtVMgYAvUrIvhPlWuUY0yjUJD75uD1NPDziMBVEniS/PLn0lLyn9gf2+oWjcEvSJeDeaMhVj
	5aSguJqyTYaLBME2Wr0XpOVEkJUg4HpFGNPaHa2reZEP44+F5BZuJ9vCWz1KN30lr/hgvkwENp4
	NscBX1cb8FE+d6u0mbtIRqHbfI0QOnoIBvOnKULyzrlTw8ka7A8UxGxF6/eF216AHFQjE+x1XQm
	A9EqHf3Tv24WrQHAQfw27Wc3oYND29gSnwrO5AeTEbVqEOmwawlW001nFotkPa0L/+8ni8+Bz+f
	nSiE1PdQ=
X-Received: by 2002:a05:600c:8b67:b0:4bb:c483:ecaf with SMTP id 5b1f17b1804b1-4bbeb6fbf6fmr295715125e9.4.1796747306415;
        Tue, 08 Dec 2026 08:28:26 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5? ([2a01:e0a:106d:1080:9658:bcbe:d2cc:2ab5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4d26sm32906835e9.1.2026.12.08.08.28.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:28:25 -0800 (PST)
Message-ID: <d9d3ca4b-76a2-4581-b34b-fbcdd2bb2c20@linaro.org>
Date: Tue, 8 Dec 2026 17:27:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v5 00/11] drm/meson: add a second RGB plane on G12A
To: Guillaume La Roque <glaroque@baylibre.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Maxime Jourdan <mjourdan@baylibre.com>,
 Chris Wilson <chris@chris-wilson.co.uk>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, Simona Vetter
 <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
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
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_082831_062147_0933582E 
X-CRM114-Status: GOOD (  17.70  )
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

On 12/7/26 17:10, Guillaume La Roque wrote:
> VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
> G12B and SM1.
> 
> OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
> Scaling, AFBC and interlaced output are not supported.
> 
> Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
> framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
> and devices-only suspend/resume also pass. On v2, a green 100x100 OSD2
> plane at (1000,600) was checked against a border drawn by the primary
> plane.
> 
> Runtime testing is limited to VIM3 (G12B); G12A and SM1 are untested.
> 
> Based on drm-misc-next at b5a1ab58fb65.
> Built for arm64 with Clang and W=1.
> 
> ---
> Changes in v5:
> - Sashiko found an early canvas release on unbind (patch 9) and a clipping
>    overflow at INT_MIN (patch 10) during local runs.
> - Check OSD1 address alignment even when the plane is fully clipped.
> - Check the AFBC offset and size at framebuffer creation. Use the
>    superblock-aligned height for the G12A decoder.
> - Send the flip event after the OSD and VD1 updates. Keep the old
>    framebuffer until that flip completes.
> - Stop ENCI on CVBS disable.
> - Set up the OSD2 canvas before enabling the plane.
> - Link to v4: https://patch.msgid.link/20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com
> 
> Changes in v4:
> - Reject unaligned OSD1 framebuffer offsets.
> - Publish page-flip events with the pending updates and clear pending
>    OSD1 updates when the plane is disabled.
> - Link to v3: https://patch.msgid.link/20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com
> 
> Changes in v3:
> - Rebase onto drm-misc-next.
> - Link to v2: https://patch.msgid.link/20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com
> 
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
> Guillaume La Roque (11):
>        drm/meson: honor framebuffer offsets for the primary plane
>        drm/meson: isolate primary plane scaler setup
>        drm/meson: keep RGB scanout state per OSD
>        drm/meson: parameterize the G12A OSD color matrix setup
>        drm/meson: handle primary plane zpos allocation failure
>        drm/meson: select RGB plane registers by OSD index
>        drm/meson: serialize OSD state updates with the IRQ
>        drm/meson: publish pending plane updates with the flip event
>        drm/meson: release canvas slots after stopping scanout
>        drm/rect: avoid overflow when clipping distant rectangles
>        drm/meson: add a linear RGB overlay on G12A OSD2
> 
>   drivers/gpu/drm/drm_gem_framebuffer_helper.c | 116 ++++----
>   drivers/gpu/drm/drm_rect.c                   |  19 +-
>   drivers/gpu/drm/meson/meson_crtc.c           | 200 +++++++++----
>   drivers/gpu/drm/meson/meson_drv.c            | 134 ++++++++-
>   drivers/gpu/drm/meson/meson_drv.h            |  46 ++-
>   drivers/gpu/drm/meson/meson_encoder_cvbs.c   |   3 +
>   drivers/gpu/drm/meson/meson_encoder_dsi.c    |   2 +
>   drivers/gpu/drm/meson/meson_osd_afbcd.c      |  36 +--
>   drivers/gpu/drm/meson/meson_overlay.c        |   5 +-
>   drivers/gpu/drm/meson/meson_plane.c          | 418 +++++++++++++++++----------
>   drivers/gpu/drm/meson/meson_plane.h          |   2 +-
>   drivers/gpu/drm/meson/meson_registers.h      |   5 +
>   drivers/gpu/drm/meson/meson_viu.c            |  57 ++--
>   drivers/gpu/drm/meson/meson_vpp.c            |   3 +-
>   drivers/gpu/drm/tests/drm_rect_test.c        |  29 ++
>   include/drm/drm_gem_framebuffer_helper.h     |   3 +
>   16 files changed, 743 insertions(+), 335 deletions(-)
> ---
> base-commit: 215a33db83473a5e9826301b7648084d1568092d
> base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
> change-id: 20261124-meson-g12a-osd2-24b18a3c10c8
> 
> Best regards,
> --
> Guillaume La Roque <glaroque@baylibre.com>

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
