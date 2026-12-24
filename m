Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F5C2606A320
	for <linux-amlogic@archiver.kernel.org>; Thu, 24 Dec 2026 09:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=poQI2s5I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nrzZMmsr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j+NsKhncJ2wDAZoToOVaeENXZpCE+DTvrfy2lwzeeTM=; b=poQI2s5IhfY3RfaJ9KTWmS4FcQ
	t29ARRxkjDJk1Vxau6g7Ed2G8/2gHdNIYcDcpM5gMwPAVHbUXu4AgAwx89kblCvLWOpZIJriJkGZ/
	4snIGEBbLLk8w9ioZ3HzgjHBa8jugaLtI6teeNNRk+eWGhogGhEL4Jxm5FS8N2E5sdqySUZIETrWj
	YBSYeJWf0dabqGofxTI+cMBgT2z45bMpKQCFheP98pV7oVv20RkjRxNxea+lgjcfGxxpYkjIhBxy5
	/wPH4tA3BeEuUkosybOjsIUPLEsA8+6T38ztf4RvtIrV17CXYqg05oKTKbw19NmdNoxZJqvFNyAZI
	C2yQ3qig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfN2-0000000EovI-01AD;
	Thu, 24 Dec 2026 09:44:24 +0000
Received: from mail-qt1-x833.google.com ([2607:f8b0:4864:20::833])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfMy-0000000Eot4-2AXU
	for linux-amlogic@lists.infradead.org;
	Thu, 24 Dec 2026 09:44:22 +0000
Received: by mail-qt1-x833.google.com with SMTP id d75a77b69052e-56094302e88so3084221cf.2
        for <linux-amlogic@lists.infradead.org>; Thu, 24 Dec 2026 01:44:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798105459; cv=none;
        d=google.com; s=arc-20260327;
        b=GOZ1MBLjQPxYCIYUdTRlQO66WD68sEhrEKO4pWXPusLYNBQGm6jJKqBpOKBHxaPV3w
         Zmto+bpYmd9QxjtPwdigzV02ad3zyz43qqfR2kiT73a77cVaYKrOpDiJOeti2/IBE99a
         //i0iY52IcPJPCLVgRD9VChe+F2JrLaM8v8U/lvfu5Hu09pisPtYp2LkI6BPqwjJz5hu
         zFMjsX6KgWY4W/SupnZBIF/jdmhtHULiALJRMgM08UklWQ5Hm5ucjWBdl1iKliZiMLgb
         VLoMbypX9xKWJ5QKvCDyqeF8nZrZ6disYKmEVqaQzGdpCoaWwQNpPaNYPR0ocvEe8qmd
         Wc2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
        fh=KeWf+nQg0wjoTstVoa9aJzKPoBfBQdi0lq62B4lkoz8=;
        b=sEY7OVWtfOyVP8JIHVYemCgWusll8H4ExlWjVvzAN67hVRlvTEFQ7mFdJu0emJPzlc
         aJAZFrp/yDIAtUvxJVXTiRX394DDXYlpm+PFqz21FSAENUxP8UEM3wHGLqYidFUOewv/
         qzWfemvMI+aUHj/MrUzR5uzdrZnypDNeDVKwN2sYAZnQpdkwhsMiPZDSFzzQGeNf+ORQ
         4PzQ7LZf2Yo3QmKJIr6IMNY5EzYHFhkeCaEAzABz+Gx9OrFnUWYP+2nahY5bzZk6puZW
         TFcK1BVqiUISP1vbr6jxm83nAYCxMc6kEtQ/eYqrp/QNqfBAiWJi3p0HE1/nHUSbM8Xk
         YxEA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105459; x=1798710259; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
        b=nrzZMmsrPNNODm3gZKibrKb0H1ChC/ZnLL8ef9QIwYzQJ9UTX0NNZHcGTG80EykWih
         x21s7DEWPrwLZl+yQzjROd4EVGRLsLNFueFhbryXXi7/2WceK0J6oaVaWJ5MYOQK9sh6
         TYtfOAE6idA7MJXWDabLb2/mTkmXlJG7xduM0y9zepo9VILkHsEjRY2zNNAwdueZNUoA
         PrAXBsr2Hs/pPA+OYCnWSAfb4HgCU3WodB6y2RjcJE/FQ/S3FTlIQ70wTVIQtBq5mAx0
         iHK8PZFOTELlLWRmXUhJXdNvgLm02LlaUlvQHI3fgdiQEX6Gq/JvQgQtnUuszxq/bQmR
         weVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105459; x=1798710259;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5B2v9P2YYvMQQQRKLPI0q2cx+y4U4v0r+SwglqmTgQA=;
        b=mU2v39wWYLpA7fZMYN6MPCfec0ZDA7P4X1nRnOUQpEfcTNlVj+V99Qu6RFeb7YO0er
         rP5ylVuDPiGK/toCs9NtcR8iBVa8vdq4FL4hkQzDUyAmuR5uKic1sAOg6oOLtq0Ss6Jq
         J+7WCaR1uY4Izn3yKBzhR9oPJnwp92dBmcGDwSOrgSzS4rylOHj9XM6VcEmECDwrVOSL
         O/EP0e0PuxLSQiBCmNtq+lFqJL1hxoeKFuTlpw7In4UONI2UMOWMOa3kE6/VOd+Ty8xZ
         palSM61qrDF9K8J/9Lu+tibcZ/+apa/FksTBCrpcFx8Td7AU2rAKzyZQPI09z/1utC+5
         rsNQ==
X-Forwarded-Encrypted: i=1; AL+hErFHXdKB8YL3Z1mmtIDfhsRXOipcrhAy4RlheLyqCa+hA8d6ETjhqDO23yIBsR5pdcrxha8wbhNPQ5ZIofPD@lists.infradead.org
X-Gm-Message-State: AB4q+uHZ5Lia8Ixy6jpDD9z2pW/xNRfgaIZvHbYgstDtKAUnKCuYao+8
	zWBZfMbHTlrBGGTdA3VosI/eJDkOtpgoYdZjoWwCjTNM/EzRCNMPtsyoOovICOA/XX1/CMLaKwj
	cN0k0LrVlxRXp2aJyTUExoM9gpXrV/H0=
X-Gm-Gg: AZFdTZf3HyNf+rnJ3w06HJolL1z6Duon2GPYzeKikZov/Ug+8ooIMz4ZHUsVpCKO4Ur
	Jy03aT7cdJ7q9OYVtIL02H/N7nPEh8v9Ha8gUwBWLgZb9JeGk2eocN0COF4IIQwIDHE4xpSTJ3e
	NE60ZjUGsSB0VlZ8kElBXQRkXNtXUM5rTnafGuMgsHC7KIW+dqRQV0+1b1ysRxQuDtciwSZe2AO
	8jiQOYIyklHiJKG80rAfLkCx1ojwiwi/Z1Y1Suat4+NrfyXBEVAawgSiKIS5SynobF7W/XcIOx0
	Rifu1hLq4LUFC36JPH4WsDnTZcwEIEkYsl+qLI2+RDh0FTf/xqxjOi7zASERoMFDJJ8gXhqRJZJ
	uVIX796OP498BPv36Dxjxit9rLU4VWkCSd7xsfGtKpffDsZqT7KzVEiw+cA==
X-Received: by 2002:a05:6214:860e:b0:921:de0b:11b1 with SMTP id
 6a1803df08f44-9249fb1b168mr174419396d6.0.1798105458991; Thu, 24 Dec 2026
 01:44:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-sc2-pinctrl-v2-0-1c5966113162@gmail.com>
 <20261222-sc2-pinctrl-v2-1-1c5966113162@gmail.com> <20261223-bazooka-mantra-61d57d5ce88e@spud>
 <CAEsGsFnOomk53qAh4h+Y7oBvnjXay-5hBZt3mmcQbpV6t3uVLg@mail.gmail.com> <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com>
In-Reply-To: <5516705e-6ebf-43e8-b923-c6ddad5bba39@amlogic.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Thu, 24 Dec 2026 15:14:08 +0530
X-Gm-Features: Aa3M54qzbLWvOmVdlRsC79JBEU1BfY6Rm_DBv9c2pkguVfgRhh6cP43jhdsfi0I
Message-ID: <CAEsGsFm5Ptp-f2s3D4m2G75yqF8=W7s96ia4x4m0S5dxjM+ByQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: pinctrl: amlogic: Add SC2 peripherals
 pin controller
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Conor Dooley <conor@kernel.org>, Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_014420_565837_E73582E8 
X-CRM114-Status: GOOD (  10.83  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026, Xianwei Zhao wrote:
> SC2 can reuse the existing pinctrl driver for the new architecture,
> pinctrl-amlogic-a4.c. You only need to provide the corresponding
> bindings and DTS changes to support it. There is no need to add a new
> driver. You can try it out locally.

Hi Xianwei,

Thanks, that is much better. The per-bank GPIO registers on SC2 are laid
out the same way as on S7, so I'll move SC2 to pinctrl-amlogic-a4.c,
test it on the board and drop the new driver in v3.

One question before I do: SC2 bank A only has GPIOA_14 and GPIOA_15.
They use bits 14 and 15 of the bank A GPIO registers and bits 31:24 of
PIN_MUX_E, but the driver maps the first pin of a bank to bit 0. Would
you rather have bank A described as 16 pins in the DTS, or a small
driver change so that a bank can start at a pin other than 0?

Mayank

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
