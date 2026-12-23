Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC331606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 23 Dec 2026 13:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C3VWOCe6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=aFcoThFw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p18XDHV8s6BeCMj5FAXF7lqAIIjrCbIIX3ZFSZ8IE1o=; b=C3VWOCe6iobztx5rAVRf+59go4
	aQCyrDpRDYO4Gsrgq8r5X/MwDBdc5aFzfE3xRhLu0xtDEH1m1wkkjoehx4ifrZyY2K5jbfmZfOxov
	q/UwmrGOiSDydD1ZL+wx5DgEpgJ/LYziLoDfd6xk/zcJfxXpBv9XUqg6thhA8H7QchWrvKtTIV27S
	S64X6yg7yrXMMvpJCmWYeFplE3kySKAbdrL+Hhi0dQxtYJBTXtd5gXqgzq3CK6qZgs0yRxTDcrDSb
	CpKn4OA+TldVb7uJChmb9idCC6gvq1v5xk/yyTdP8U4kvBzZLmZalBuBN1fXUBYuPd/dmy96BSCBe
	Cirszxlw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgM65-0000000DRJ0-2Ds7;
	Wed, 23 Dec 2026 13:09:37 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgM64-0000000DRIi-3LlZ
	for linux-amlogic@bombadil.infradead.org;
	Wed, 23 Dec 2026 13:09:36 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=TYsKOO2QHQt099/yOeUU+Fn4xGgs5m9AUVLR6TMleJE=; b=aFcoThFwvyWyOpkT35eHB0fg7A
	X9O8gMaAg1EBHc69pNPknpw5AV0wGqaUWjg7CCGA9B34q97cJd1Fu77oTJgmzegfp/Yejd+p+Rsau
	Davb0UGE5ED8oj37rRNvF2YaAHWBunyr0OGymRG5XIAULy03T8+uKbybAROo3Xd6tOoQtFTyQItUI
	MHyzRiqSWoIsHnWtHMfr6QP41YUyqmGZXUSmzO9upnG7UTPb+NOdaBhQfhYFrYx8pBMy+PdEsIc3O
	yC8igZCxi3CHlrRwGE9M+8SGQux4cYy56rNo/9lBFoBSJdi2jnVB0LsxOJW9sCcvFW2ey4IOuusEf
	vPQT0t+Q==;
Received: from mail-wm1-f46.google.com ([209.85.128.46])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgM62-00000008K2Z-0ANx
	for linux-amlogic@lists.infradead.org;
	Wed, 23 Dec 2026 13:09:35 +0000
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so5582145e9.1
        for <linux-amlogic@lists.infradead.org>; Wed, 23 Dec 2026 05:09:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798031373; x=1798636173;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYsKOO2QHQt099/yOeUU+Fn4xGgs5m9AUVLR6TMleJE=;
        b=oUTYtT2pLgww6T4EGc0Jdee2LZMfaJJyjQlTWaAXBUluox8xDKr1fAUe2zBenB1qrY
         i6Y51nYeKBEJ8gxwGCQjYfvdSxW/xKbeYlfgNz+qEgGsml+8taX+DjcaZRMCktr9Ortu
         bdMiMwo06pqYcKL03UZhOuswC1Ed83rZQV2S/eTsijQMpgoQUVioS2u83etNgHA0kJ/X
         65+aSVimNtk10eMMqAsQ1bt16c6r1LieDJo/b2l/z64yk1ZzP/zq30V9dDrNEMeQgq6K
         r12leNVaOk1u/wuHEohh5EM87xsLQ+/fkCAhBVJJQ76zFR2StdWUF4+4ZOKE9daaTdxU
         IoaQ==
X-Forwarded-Encrypted: i=1; AL+hErHvbgTKzdRRo9pAQSaK0ZClNA3OVrJwMK0myrkYVPfc03vBTGEPzpIkV7LJxHRiayTH8D3xG8hZghHUjlpl@lists.infradead.org
X-Gm-Message-State: AB4q+uGXKMoUBlsCOpg6IVCvL3n0rbv//ZdZRAowTPXEviQ4idPXVTfr
	2veRDz8jzF9g6HzvMjg4XyfrASil1wLs4JrGd9VfpTDPmMv8Nc01ndn/
X-Gm-Gg: AZFdTZfaFvl/oB6NeWUWI2+l0YzcklVFbANqzqaNty9d/HslYVuRhWkTGCXYX1WP2Sr
	W4VRgtQJPpt/SMatUs9+zrGt6SMp7DYOim5y90RzIsoq2GahSJtMzr5iV3xVnIW5HG0hu7orpDj
	49/dMqBJgAaTvNPiw6gxivZ91W3VcTQztfwwOp06PuzKWN56J1Qf/bmuUF1ZSjH02Vh1ontmbEU
	ZedExQzX7pi9h2yzcZje1Ow7GvvbgI5oRlVE01lYaLx680jXUEIXbO8H3CeLkN9c3KJbT86Swom
	Pc1tKZx1LgE6/v+mk7Pd8JSGLozkHDjFX9T0DD5A79OHCcmC1oSyVnCfDcV1U7qovXuA9m+d83G
	mfyh/klLXgyblmBwW6gt90yZbSHOb8qdqSgxtoo/RQLHwoN6hfZ27gPTirllgjJqCx8NZYstqZi
	bXIGVIQvTkxtbkXhbzzbjAuN+t+48XN1s9o6p7527l8CyEy6YgttwhFfayPoEJlRPvyXPyhuROZ
	J9WCJQkLrlMVJf8WDET/CuVuZAYkZvcz+Z3dYthGr284tJWyWSXor7OnQSG7PmSKTh96GSgT9XO
	WrAMATKcIOlcOokJcP31iB5Yp1yJt1VLr2tkR7/fJx25pz5ztpz8pYBmcHLOqECc8GLUUybDgzz
	CoY8k3K7rGQfOEfimYBv7sqYkq0uJ75whEhlhB4ThHjDUdA==
X-Received: by 2002:a05:600c:8b74:b0:4bd:c248:797a with SMTP id 5b1f17b1804b1-4bdcf88f629mr99358095e9.5.1798031372727;
        Wed, 23 Dec 2026 05:09:32 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm190787325e9.13.2026.12.23.05.09.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:09:32 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFT v4 00/13] clk: meson: gxbb: let CCF drive the HDMI PLL and the VPU VCLK tree
Date: Wed, 23 Dec 2026 13:09:30 +0000
Message-ID: <20261223130930.1093677-1-tanure@linux.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_130934_096644_46E2FDF4 
X-CRM114-Status: UNSURE (   6.06  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

On 22/12/26 21:50, Ronald Claveau wrote:
> Tested on GXL Khadas VIM1 HDMI.

I tested v4 on a Khadas VIM3 (G12B) together with your DRM CCF series
[1], so the G12A set_rate paths are really used. The black screen from
v3 11/11 is gone.

The HDMI PLL, vid_pll_div, vclk and the ENCP/HDMI TX clocks give the
right rates for all 13 modes I tried, from 27 to 154.19 MHz, DMT and
CEA, with and without the 1000/1001 rate (DCO from 2.967 to 5.76 GHz).
clk_summary, meson-clk-msr and the mode pixel clock agree each time,
and the picture is good in all EDID modes.

A small thing: the commit messages of 06/13 and 11/13 still say "Add
CLK_OPS_PARENT_ENABLE", but v4 no longer adds it.

I have no GX board, so this covers only the G12A patches:

Tested-by: Lucas Tanure <tanure@linux.com> # VIM3 (G12B)

[1] https://lore.kernel.org/r/20261222-aml-drm-to-ccf-v1-0-da0a6effd5ab@aliel.fr

Thanks,
Lucas

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
