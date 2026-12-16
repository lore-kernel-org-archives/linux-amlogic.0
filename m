Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B532606A321
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 15:47:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eCRkBkQ1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Th7h6wXoDtxsOc41WPmLdMW7Q/W6tJJrIN/fVc12ouA=; b=eCRkBkQ148aU8CNAmn1jTJmNfc
	uV/JNvPaFblQu2WnxXwoRMtDhmTv0gUe/NBbp4832nl1Z92PIpJDDVavpq4tv5QwI5HL+eL1a4STa
	cmuKFveXiwaDgz7s1HZUQoutfdhIqBOQ66C/6eeTi2MPeIv3aFmUq59394Ei0oQi0wlVBzamsymOI
	YzHa3uo7/+65/2PRQD6FUEYya6S+zWvD6PWeKOF+5BKFIjY6VdCaqDmwNR1dqJo0rZ4mOuVhi6asR
	O6ym9Ssmh4ti5wtQCr6TDphPcxuqt46v6GowgeUR+fERKISc29EFVxUcScP+2T9Hjeee9g9hEV3H7
	eqcFTYzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrDV-0000000EDks-2Qap;
	Wed, 16 Dec 2026 15:47:02 +0000
Received: from mail-wr1-f52.google.com ([209.85.221.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrDT-0000000EDjY-1lQ7
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 15:46:56 +0000
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4e8cea62795so109297f8f.0
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 07:46:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436013; x=1798040813;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3kpmRdCyNWXoR2A6Pix84bi2KzhlhIIvxYTtnD1WOsw=;
        b=B4XzyfABQDS7RJsxm/Ko7eqtngCmICsp8VDP2ATTb4mXVw637gvXuSijf5lJ8uZlC0
         ZmLWLoFA6wnyAu8C/6ijytR+k1mWuBAJCVTdp//0I+HBLfvDFX4sye6Fnhdgaim0IHMc
         4V4sfD9pB5gkahNbfxAmG1wZ2EDHzo/waqkBfdbtzdLGtNRXb/IT3ZWbLlyY9AuAalla
         nGxKbzhdtcH6YGn1pGYMGmSEkRm4uljxW0+BDoLdcdYn2wjGV66nj1lkSBRrA2EHQAFe
         rolsKejuAe4D3nP+SLumaN4Rz0m+pC93qaD7qRW0t131ixfluh8Iaqj1vUrW789tTyPO
         nheA==
X-Forwarded-Encrypted: i=1; AL+hErF4oYu+Ydzefn2xC1qXXcOmHH58NN1FREgfoLfphGDhlr5QRyIKqL0iXElYPF/fjnL5hj3f7TklEW+woQ3c@lists.infradead.org
X-Gm-Message-State: AB4q+uFkqo2pkCr8WloVuiiSvCx7JFHlDVX5uF8+MjDe2Okv2UtbkBop
	pklljEY/7kNBfKpYl5mBnadKUbw/Cqse0GKQRGUB3MYOU6Zus6CneC58
X-Gm-Gg: AZFdTZf81LGmyOPUrQ/loRoTgH6NBDMTMdmnDyjMSm3e7fgd6ttPvpOt0lzIQGXgyZR
	sHHM4vrJG68O78G+krhwCGp3AIRPqcM+DskMYQwC6OArR4IRvy+lnkkDseF4K73nRFvKPuGciLO
	F2vYjScwZJaq6ITEkA4kKWu6w4yrU31CHl+M+wgXsuMpAFSzieqeOhGuXYOyZJZr7aM/3nKM4Jr
	pkb1RrW9A880MwBfYLKRXXw9ofcRjdVPqMmjYTnpiNgjbzJ+fT1Xe5EWDrgejXCO3GHJDWHX1FO
	ugBh8gcxqai9j6l6gxqSJnEkZJglds9pyGr5/XoyvMph3clXpzJp9MWh8SuRvfKAZkkcYD+miHg
	CHEUazEx1g0+hF+1tNWXli57t4oximtdPJVSZMc1zKbwo37o4lAqWcmTFPVCsihqDh2ecWay+an
	ykz+3Og2dJQQKRQ2bgrp1LhYoXGwEp25U7zX/5V+H/3u4XpPJIRB3nwnYvENrsGGwN49er5b3k6
	ph+vF/lWHV9qlIOADOLBQ6jBUBO6ZdrWD/toxHwW6h98lg+uotT2n/jVGKeFDByqqPRKNF3W1An
	710MegcEwZUsMKsfZKgRYENBUaRZwacKq4QxC3mwK2E71p77u5Mn33md874mgrgvQ70SdoLpkMA
	9N0ZM08QTFgIrLW9UBaQCf9HlTUhDDbRsmJOhw8JiRtAEfA==
X-Received: by 2002:a05:6000:2709:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4eb8483ec17mr766742f8f.19.1797436013376;
        Wed, 16 Dec 2026 07:46:53 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm6251570f8f.28.2026.12.16.07.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:46:52 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	Ronald Claveau <linux-kernel-dev@aliel.fr>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali GPU
Date: Wed, 16 Dec 2026 15:46:50 +0000
Message-ID: <20261216154650.1406363-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
References: <20261213100421.907799-1-tanure@linux.com> <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_074655_473897_E6FB9994 
X-CRM114-Status: GOOD (  16.23  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil,

On 12/14/26 09:51, Neil Armstrong wrote:
> It would be better to reuse the current drm/meson by making it more
> modular, try to move the current GX/G12 code into callbacks and implement
> the T7 with this.

OK, I will do that. I compared the registers: of the 81 VPU registers in
the T7 driver that meson_registers.h also defines, 79 have the same
address as on G12A. Only the two OSD scaler control registers moved. So
most of the T7 VPU code is already in drm/meson, and the T7 part becomes
small: the encoder routing through the secure monitor, the per-OSD
colour matrix, the OSD blend and scaler setup, and the video clocks
through CCF.

My plan:
1. A refactor with no functional change: a per-SoC ops structure in the
   match data replaces the meson_vpu_is_compatible() checks in the
   plane, CRTC, VIU, VPP and HDMI encoder code. I can test G12 on a VIM3
   (G12B). I have no GX board, so I would need help to test GXBB, GXL
   and GXM.
2. T7 VPU support as one more set of callbacks.

I would base this on Ronald's CCF series, because it also changes
meson_drv.c, meson_vclk.c and the VPU binding. Is that fine with you, or
should I wait until it is merged?

> Separate nodes, as today for GX/G12.

OK. The T7 HDMI transmitter becomes its own node and a drm_bridge driver
(DRM_BRIDGE_OP_HDMI), linked to VPU port 1 and to an hdmi-connector
node. The HDMI PLL and video clock setup stays on the VPU side, as
meson_encoder_hdmi does today.

Other changes for the next version:
- The T7 HDMI TX PHY has its own register block in the analog control
  area, accessed by MMIO, so I would keep it as a separate PHY driver.
  If you and Martin prefer it inside phy-meson-hdmi-tx.c once Ronald's
  series lands, I can move it there.
- The clock patches (HDMI PLL fix, video, VPU and HDMI TX clocks) go to
  their own series. My vid-pll-div patch does the same as Ronald's
  03/18, so I drop it and use his.
- The cursor plane comes later, as a separate patch.

Thanks,
Lucas

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
