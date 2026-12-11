Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEEF5606A331
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 20:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Novuwdi3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcJy8Cdn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DP3kVqxgOHb0w8JUNSY5S7liOTn/SPbZq3bgvMxb5bg=; b=Novuwdi3kRlrLfWGsSLhLGkzmW
	RlARamDhKrScIqnRUTFr1scWtZQ8rlg89aimn6o1cb0cnlBWSAlQ+Vc/A0EzCAQD+iQjlkyxm/dCB
	Emcd1y+IEk7eXvWxXJw5zNPszsDB58sj0ngYqLzxcC3Yo31Uuxle8aslB+CBU9NHUPGPy+lYEXbNq
	GzAi4IwZ1+2RU9qybE7w7W1X9/frvz9wN3nrYYwgghPCXyA/It4OCfNrCAPfhXM8hKF81HZjvuaer
	BIqOiC7q+aO7vuGe6uUPdxNwdF3R2MoNJFh3a+9ErFjsIXgvULo1syJ/MZGTYYJLyX8+Lr9u4xsND
	l/Y+Otvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7S6-00000001wcW-20ua;
	Fri, 11 Dec 2026 20:42:50 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7S4-00000001wbZ-3BQT
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 20:42:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 45CB345D7B;
	Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021768;
	b=WhmpSoG4uFtWIWNTaASnLSGVKsZy8P8h9S3HKmtgKhAedwjQ99E0I5w0zQUxPD4CusFD
	 TIRnmZHSxw8W6cRKd6yzC4h07S/6ZyH38yyNb+iqn7A+dVmPT+je34Lx7qDpAqqcFivwG
	 dmLcJHO6oeQmkdPtu2oC/V3vmTX9SVwybna9HxDf0DJ14lHYkB2e7Lj4DRvTNzUhGq8AB
	 AYoXI6IFae89yBF66bPygM8U+p5hLp65kt6RLximbSA3ExpKMUgpAyebkD10p2iQ3jxQ/
	 RlSv2o3hZAEmRRQ5Ebooemykfnz0j082CCIB+d7yV8jcwgdK6IrZ745BSNbAoJW5oUQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021768;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SJz256a9/145Rcy9bUW8dZo/bdWC3ShMEP9H40PBLBQ=;
	b=B8M/kBwdy2pWko52SEbUpFy61hlQZQs2oGJxaobPxZf4ydKCAAkM5i+eNB30/IXFzQ8X
	 I9+DtA7NH8D4ewjUKLnmFYEHmJj26y4JqhluLJM5PSXN0R41CZi5u/PAMRPCqJU7hLCqm
	 7jI0aFtPo7/0myzrGEP6sy8OyQiENakLCInXoG/ug6bpAgu+BEbPyfEhKuG+wlDyxQaAW
	 r3d0yATKn1mTkvJJTtqgT1YKhuWHNpgyUazDqzNay5W3HseZurseYcmNkLdbT1L6sdRpM
	 L+zVfHiWlzVU9krNHY9IxwyyYW2+U+WNfucQtdPXjHh9fuJBOxNrWyiatFHLSWZ+h1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A50341F01563;
	Fri, 11 Dec 2026 20:42:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021768;
	bh=SJz256a9/145Rcy9bUW8dZo/bdWC3ShMEP9H40PBLBQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PcJy8Cdn079th4ChqWds5yao8lvP+ms5/VDc5zH3N1Gw8N4AwFd6ag0ggv4Tmtjr9
	 +6ZQoRCcS8//Ha872IVIWXtRWOuyjfnvNZuqYLwbNs75Nl98KFaLC1jJ5cIcsc2HpZ
	 8Sm5wvp7C7b/4OIPFunKPNw3FEWWFppRAFvGoMgJjGBCNhRwr5i6T1IE3jwWdtStAB
	 NBnEaJfEI6/TSueME+kOzKW5YZyWpWlxtEmsyohz+RxDP4RhcyGzUuPT3QQa5uBqO7
	 fPpbQUXtjSiaMG6ZzyZ6czTIjZtm7NHm/t2ZJiKhHIcyn1FxsMOy3o70MO001D7CLV
	 sHq6XI3oNDWgg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 271E852A7C;
	Fri, 11 Dec 2026 20:42:47 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Fri, 11 Dec 2026 21:41:44 +0100
Subject: [PATCH RFC/RFT 01/11] clk: meson: g12a: fix hdmi_pll_dco
 fractional width
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-aml_pll_clock-v1-1-2c8087f6b0f1@aliel.fr>
References: <20261211-aml_pll_clock-v1-0-2c8087f6b0f1@aliel.fr>
In-Reply-To: <20261211-aml_pll_clock-v1-0-2c8087f6b0f1@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1200;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=/298bio2MkNIAcqIjaB76uUw6lNn5vvuaNPWlc4p/3o=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMguWFnF3LuqsOHj/2Wq8gsCJxvwqbooCX9gq/DTXtx
 24d3cjXUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAEwkIJThr9z2J89ONfW9DP97
 xvTQ2o/2R9aFzHmVKPvcqlHjys3fTukM/0w+53DKnt+6MLGy903nsuJPm+45/b9zQahKXbus0Eo
 uiREA
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: linux-kernel-dev@aliel.fr
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

On the G12A SoC family, PLL fractional parameters use 17 useful bits
(with a 2^17 = 131072 denominator, matching HDMI_FRAC_MAX_G12A in
meson_vclk). While fixed_pll_dco, gp0_pll_dco, and hifi_pll_dco all
properly define a fractional width of 17 bits, hdmi_pll_dco was
mistakenly configured with a width of 16 bits.

This causes clk-pll to compute the fractional multiplier with a 2^16
denominator instead of 2^17, and masks out bit 16 when reading or
writing HHI_HDMI_PLL_CNTL1.

Fix the fractional parameter width of g12a_hdmi_pll_dco to 17 bits.

Fixes: 085a4ea93d54 ("clk: meson: g12a: add peripheral clock controller")
Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/g12a.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/meson/g12a.c b/drivers/clk/meson/g12a.c
index 10e45e639b20..667ae27dcadc 100644
--- a/drivers/clk/meson/g12a.c
+++ b/drivers/clk/meson/g12a.c
@@ -866,7 +866,7 @@ static struct clk_regmap g12a_hdmi_pll_dco = {
 		.frac = {
 			.reg_off = HHI_HDMI_PLL_CNTL1,
 			.shift   = 0,
-			.width   = 16,
+			.width   = 17,
 		},
 		.l = {
 			.reg_off = HHI_HDMI_PLL_CNTL0,

-- 
2.56.1



_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
