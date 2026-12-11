Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E30606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 20:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NnL3+WqZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nemhbx+x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FdIx20QvtwBfmmIRAGu7OS719A0D5XlpZREUPReBLNs=; b=NnL3+WqZ/VM8BCGl9j3rgbtRka
	ZmpOS/xQe8LFksQUUqWZpJQK71Fx67CyZu3PN2iqlDIHoPLUHWUmVlRPS92cn2IfNDsZ0YDsjO13X
	R8n9u7mtF9FY1GuV+fI2BpoD6eOX+uu490KXD7BYqdR7ciUM59hYeCRHGZ96V1bQXB+ZBfQAgdUEx
	hLPl6jfI5o0vucyN5P2y5LAZWtFvFw+FuB99N+FRYutksczfzm91IUyfPEhsyODBglRyqOuI6SNHE
	91P1V7JcCmoJpEHhl55/itMJDPwhvsBzOG2SA3Br16EFhp3aj2hOt8KM2B944+P3zg0FLZxD+qKJL
	aDtV11nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7SC-00000001wiX-0kZV;
	Fri, 11 Dec 2026 20:42:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7S6-00000001wcL-1YnU
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 20:42:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2345943789;
	Fri, 11 Dec 2026 20:42:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021770;
	b=0qIovrwLaR71+q0sl8awtSNk9C4TofQq5PjifU0KHUTlMpQS+/o9ss9OPtLixzGEATRX
	 Vf4LG7ye9rjFm6NL2WHJcbszSFQiOlp7C1ZhCXvOighfQJo5/jRMymGvaERYJsugptf/R
	 ywOgxeGKETd4Du2sEVVNosmQsHE5TjuvIGun8Vx1+0VdCKJpolYrpFBXIl2dY/Rct8W32
	 AvOoWdKdkU4lPnvJ2moTE26aWmlS9z7FZA0eb0FRL2R/XUULvZoQ/qeUGQIHJmLxVuwQf
	 By0l+WCs/p4cEhkeTBueO2qXq3xZfWcyA8eYJb80U6Y/9KADC7359F5bja1OrUbOo6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021770;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DyPvTK4kRk8a+D/cwt4cWMyUXM6F25ws7pGkPuco7K4=;
	b=A9xwX/0L1rceVQjak3zctHAnqLZI/8w2uqGEwjd2pzMwWLRhTZ7T4xpmLg05bkBuQmgW
	 +3Npe0AlGBX/4oaWetNFdNNmlJPOrEmCNd6fgzcaUu6CvBAbl4ECtZZtPoMvJ0Me9utnm
	 RbROvT8VKt/4XO5kEIAITZxbUmqabm/K34oYZG5nTF0nPzm5ZBxCJMiBc9VURtzpvdh1h
	 er+Ng3non/dopYTyJDPDRf5o7cwDCzTjR2OLLKIn9/iP+Mjf2TrUYAiJFkgM59pOM+KIx
	 2831Aki8ALwf8VnqpdUAziCMSYMY8WdmkFfsDBt2P8AlwEiIrRmoB88Cyj02BJYFhMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 669511F01562;
	Fri, 11 Dec 2026 20:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021770;
	bh=DyPvTK4kRk8a+D/cwt4cWMyUXM6F25ws7pGkPuco7K4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nemhbx+xyUcOFMsxZTVzNLlMTZGbwQgw9mtCmJIX7M9JQApDTaoQSmMc1L0mipDmj
	 1vXYD2ZuzxHABhYFRprrbO8uAGr+O4fBIbj+Ry8miWJW9OqNEukQmZLMNzBe9PBaTD
	 gtRgAk7F+tkbAXU2cy4HOHOWcvgJMVQdWRWmnktFvmhLZ18YFkkKPVGAcQ/BNIE8vw
	 r3WnH/w6wI4ije0mJLARs7LRyAU5Tfap0DiEFOzFb6z36XcAfrSOQEGElTocmc8uSf
	 BVOf41rQLqma7rtvftSBsxr7QLPNVnfyP+pMavmABsa6mI24frhl+yrKiLRKHjklrI
	 +GBbThw9pmCzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EB7F652A97;
	Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Fri, 11 Dec 2026 21:41:52 +0100
Subject: [PATCH RFC/RFT 09/11] clk: meson: pll: add optional prepare_lock
 callback
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-aml_pll_clock-v1-9-2c8087f6b0f1@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1724;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=2WmGD0/nXa5h5F1f2+4MTFPl81+130niOVBUZm9Q/F4=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMgtOzI5+v2Rml6C2NePLnH4f65QfKtz7P2nD0Wqfka
 pYM0QULO0pZGMS4GGTFFFn651qeeHf56Jmve9RTYOawMoEMYeDiFICJ3MplZNi8v3NxJ7tese2a
 o2w9zokcv9L9EvPMGfbrd934zxTrLcvwP2+9LB8X79r/TcXbhCSW/Mg4UWjxzCWfQ32nx8WFktu
 E+AE=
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

Some PLLs, such as the HDMI PLL on G12A, require adjusting analog loop
parameters (e.g. CNTL3 to CNTL6) dynamically depending on the computed
multiplier (m) and fractional (frac) values before locking the PLL.

Add an optional prepare_lock() callback to struct meson_clk_pll_data,
invoked in meson_clk_pll_set_rate() right after programming m, n and
frac, and before enabling/locking the PLL.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/clk-pll.c | 3 +++
 drivers/clk/meson/clk-pll.h | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index 27baf9d23fed..425a63026b7b 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -496,6 +496,9 @@ static int __meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 			meson_parm_write(clk->map, &pll->frac_mode, !!frac);
 	}
 
+	if (pll->prepare_lock)
+		pll->prepare_lock(clk, m, frac);
+
 	/* If the pll is stopped, bail out now */
 	if (!enabled)
 		return 0;
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index c8ca0a037413..1d5127c764ca 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -10,6 +10,7 @@
 #include <linux/clk-provider.h>
 #include <linux/regmap.h>
 #include "parm.h"
+#include "clk-regmap.h"
 
 struct pll_mult_range {
 	unsigned int	min;
@@ -35,6 +36,9 @@ struct meson_clk_pll_data {
 	const struct pll_mult_range *range;
 	unsigned int frac_max;
 	u8 flags;
+
+	void (*prepare_lock)(struct clk_regmap *clk, unsigned int m,
+			     unsigned int frac);
 };
 
 extern const struct clk_ops meson_clk_pll_ro_ops;

-- 
2.56.1



_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
