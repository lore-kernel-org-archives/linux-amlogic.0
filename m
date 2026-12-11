Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC976606A325
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 20:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZFigoC2/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mw5e1q/U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rvrZf73QNXjDsMAVpqlNs3csxNb04aDSpYbXs4b8T8U=; b=ZFigoC2/MOA0HRZNbqrxoeLUuI
	R46FgrwyrJNZ4NPDDaHZwyIFYL423SMJJqcyCBZnkzWnI96SE4LIMVdhjZehQv3gX47CAunLRp5a9
	Ihgv3jsQ7EqQKu4PFZQMOVswv4Bgb7F1ZXAHXlt41nuXM0qcbLroZpivZk1/+rhLTJx5dekGpoWF8
	D1d6/ye2XfpkgfGK/TXiL+Ir9fuJWrffgl2DetbDMo98GGlDyiJv2A9rRQufg/rWjpmkKvZ11Ro/9
	1yQbUYdfDiWINSRrMQTIBFX9gzVR2ZenTTbDAbq0Mt1gefuMjpVmnTthNBvsol5M4zRvzbH4sZIII
	3t+dvGfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7SA-00000001wgj-3rNp;
	Fri, 11 Dec 2026 20:42:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7S5-00000001wbi-3edQ
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 20:42:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C86B845F58;
	Fri, 11 Dec 2026 20:42:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021769;
	b=PklTEH7gENamLVCpBe7PTTTG81BKujxaKHCjjtJQRFxGw6feBEBpN93o4frYNsEzWZcH
	 NG4YnLRbUk9Y91ID+Vn7dx8nQkRJZRhJl0sRWsC4Zq0PEcKI73zVmvCQ+pMISqTVQi1OF
	 JUecFq3jD4Hi3HUP6dXhFsX51zEwN4amoRd656nX7Yjjmn4GU97SSzxJP98nfZo/rDggg
	 xl2CUGMT3H8oSMC2//nvq4ibhrUE1HCkHQ6AafY9SVxr8/FdDVrtJ66FNHHN1LS5UbY/d
	 yVDUfNSDTcAdmsj++Z0q8JwsGV+UR7rB3u5ngTGU4C86AhxxIXN+EyG+yuYVqWTQkLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021769;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yt60Ai7svMXTLTMZYCfnXoDbBRK/ysxfAPSDmXjjhnw=;
	b=KCb8KecQvr4WOWR2SH8XW8NIFE3Lxn93kM6JA8Cy0TFv2BR9xQOmI6xidcV1Fs8qgsgg
	 Y8VAQYYEocr2UP0a/DRHoMA6NIlW6LlAkbYwa9nOSFmR6+vs6Sc2Nv5dFt4Wiio7wy5j4
	 /JgcCA1LExj8X6B56Ta5MDG3i479CSskmPurCLI+gi3y9bNTYJv6pxBPdUHp6MfcttNaY
	 1IGmlbtsEb3TFn+HqnFC4ltU/ZeiU7Wa8ENQ5ZHqB22SzGfFFeaPt9qQ2PUCQ7cmOLD56
	 oQ4/0D1rEZlcrW2W4ESKp17gyJSSsmqgZrntQTnAKxgn8vvP+BOb7oq+EujBxqiskDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 122A41F01564;
	Fri, 11 Dec 2026 20:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021769;
	bh=Yt60Ai7svMXTLTMZYCfnXoDbBRK/ysxfAPSDmXjjhnw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mw5e1q/USNb8z9CfilhB23OkJXv1S3ZFww70nmD2DwL7vPAV3ts/wGCEwuszqql15
	 3r2drhOT842ts4W1PDO0lidrPLqB0rnla/0GHLM43E1B9HvCy2/4viGTjLw+ZJsnLo
	 QvtY8xmjp/KRrQWGuWJScc6SvF1jMC1zgPFW6qG9/X22RyCWVwzAJKWMnfiIlGqJei
	 BArsL60tQ+IW8XMuB1bUoZO3xuIMrOXoEwIpyyVmslFGXG3MLNI2Pt78ejU6asGZgu
	 gcy7q/TwO42zLXYlB6XCRrkDuSx6DWlm0iBtDlnRtJqKi3d25f1P1XICAU6H2ZiFs7
	 /svIEFlAb6mCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 923D652A90;
	Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Fri, 11 Dec 2026 21:41:50 +0100
Subject: [PATCH RFC/RFT 07/11] clk: meson: pll: avoid infinite recursion
 when rolling back rate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-aml_pll_clock-v1-7-2c8087f6b0f1@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2575;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=TIEIEdxqb/zbCpAawFd3rjlwHyercD5cBByO7pEpI24=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMgv2S9AXiBQ2ZP03Xyx6qUnF99/GS6L0szyds23xj1
 xQfZwrsKGVhEONikBVTZOmfa3ni3eWjZ77uUU+BmcPKBDKEgYtTACZybTXDP6MjjZm+WzcIz/k+
 4+IRC1NZ3f2cC7WO7NhampGzLGHjoS8M/71Y5DOyrC7bdxw6qbsmz+fnyizJzw/nN7NNND5rvJ6
 BjQUA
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

When the PLL fails to lock after a rate change, meson_clk_pll_set_rate()
tries to restore the old rate by calling itself. If the PLL cannot lock
on the old rate either, this recurses indefinitely, as noted by the
existing FIXME.

Remove the part of the FIXME about infinite recursion

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/clk-pll.c | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index 2caca36f7105..27baf9d23fed 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -463,8 +463,9 @@ static void meson_clk_pll_disable(struct clk_hw *hw)
 		meson_parm_write(clk->map, &pll->current_en, 0);
 }
 
-static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
-				  unsigned long parent_rate)
+static int __meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
+				    unsigned long parent_rate,
+				    bool try_rollback)
 {
 	struct clk_regmap *clk = to_clk_regmap(hw);
 	struct meson_clk_pll_data *pll = meson_clk_pll_data(clk);
@@ -501,20 +502,31 @@ static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
 
 	ret = meson_clk_pll_enable(hw);
 	if (ret) {
-		pr_warn("%s: pll %s didn't lock, trying to set old rate %lu\n",
-			__func__, clk_hw_get_name(hw), old_rate);
-		/*
-		 * FIXME: Do we really need/want this HACK ?
-		 * It looks unsafe. what happens if the clock gets into a
-		 * broken state and we can't lock back on the old_rate ? Looks
-		 * like an infinite recursion is possible
-		 */
-		meson_clk_pll_set_rate(hw, old_rate, parent_rate);
+		if (try_rollback)
+			pr_warn("%s: pll %s didn't lock with rate %lu\n",
+				__func__, clk_hw_get_name(hw), rate);
+		else
+			pr_err("%s: pll %s didn't lock with rate %lu\n",
+				__func__, clk_hw_get_name(hw), rate);
+
+		/* FIXME: Do we really need/want this HACK ? */
+		if (try_rollback && old_rate) {
+			pr_warn("%s: trying to restore old rate %lu\n",
+				__func__, old_rate);
+			__meson_clk_pll_set_rate(hw, old_rate, parent_rate,
+						 false);
+		}
 	}
 
 	return ret;
 }
 
+static int meson_clk_pll_set_rate(struct clk_hw *hw, unsigned long rate,
+				  unsigned long parent_rate)
+{
+	return __meson_clk_pll_set_rate(hw, rate, parent_rate, true);
+}
+
 /*
  * The Meson G12A PCIE PLL is fined tuned to deliver a very precise
  * 100MHz reference clock for the PCIe Analog PHY, and thus requires

-- 
2.56.1



_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
