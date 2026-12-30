Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C002606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 22:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tDhsvt8s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iweKA86H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5yu/gqKj7kD6Kofk9MwwBTXOCGuqnrY0et7kwCdreYw=; b=tDhsvt8spM3jLdvhXE5nFmLg49
	PFKQb9QoMSw1IHgDLII0tg5pq07U5Uu1w6ww+5yqfu6HLnvl4+T/TwOQrcNRSohlO59d+mpfIHi5B
	Hw9hsUmQ2ZQHqZFiIstNbnSNEFZJe/RyMaB5MdYCPiSOifTDVVC5OlkxlF/PVU2bTt5LTVJxIYOJJ
	KrXfRRmJgR+66V0bogm3lkewDFMbWJ4vBhsn1C/RT6CbJ+B1/0V/MgvqPdYaMEPD/BlhO6Lu1C1zc
	h1lyVmXG703FsAIz6F6KOw4K6EzX7VCKPjgMrUF3LwZ0OVLuVY3r7c2gZo4yz4thVXVGxfjxIdqAs
	/YlCH6Cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2Dd-00000006Wh8-1Y1T;
	Wed, 30 Dec 2026 22:32:29 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CP-00000006V4N-3MkD
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:17 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so54723055e9.0
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 14:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669872; x=1799274672; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pU/asZnNiFPbEHZHpyg3B2kqpNwjNYbH9OrUKsIDKsE=;
        b=iweKA86HDGb30VbmW0Oqw78iMXc1MyNETZKi/4Q36fVeW6UQGcMeEhJ3SPWrN8qx07
         pXH7uW5NUuck7+nKztLCxqVtcEz+A6ZnGKfF+DJBNnar7WROkHiULjJyJBRWJWgDi2ms
         oneUUPjQiQJe0eHsFkFzq9W91lCbSq+QBuTyS6FjVlkB8qgiBh/48ItLskeoIsG+U1cO
         sJKjK6NfNDEb1Nffhn4B8tV2rHSpOTGes5EMheDCoBnZGmlIt62o1OUmQjGQXtNQYWsO
         1bzG7y5G/YpOEs+ImVxsnwiTLLVwhMqBvZCDK/h7MYJVJlnKrtBM+IuPY06z5wuB1jOn
         /Rcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669872; x=1799274672;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pU/asZnNiFPbEHZHpyg3B2kqpNwjNYbH9OrUKsIDKsE=;
        b=W6JicsCQ18lAUjKMyQsF+/R213NTi8MyfeohSpBOr11xSCO/dIqYyIC7USyng2bSIW
         FT/ueHwC7XL1B0OYacCrYR/P2dHYWI54S0CcVTPh5uWr4VN6udGk3gjPPmOyZsmbN/tG
         qXiRRMtL4bCPAvz9OAxYpJB9XIXX8EcEQaUnvPM/HTgzeBAWu2q7aa+GRUHNDb5n8ukv
         ADAXJCRHpbWj4d0JuGBqHl9Iz4uGgDn03sr2aq53/VDlyaU5hhmZNzHyRBrgkbYOBdZr
         9z2LvnsQkcr3/KuGy88xCRsrbZrSq5Y2zxx6Vo/1c8S7NnEtrEogLkzUuAMZId7vHv3g
         YsjQ==
X-Forwarded-Encrypted: i=1; AL+hErEHpz39rV8Vh/E6F89wampGqeiLJBSZwsiAG47vesQll4QjeDU8E2SQZRU183oTpgZL7HIfVEZOohUc7cWf@lists.infradead.org
X-Gm-Message-State: AB4q+uGeGHfyQk6V3/eHyH8x+GqxlhxhGJN5typU/xY1veazFS3VIhb3
	1SN5gaJRHUhlHNtuc8ihYH78M7UmDGFRYUaitSbs2HgWhpaL96udRZQDm/7ReXH7R5g=
X-Gm-Gg: AZFdTZf0rP4+xyO6fFjt3RmHptzZDMnCAb9nuRq6XmUjxBk06t4yzlSNnAMUASbBlIQ
	xQr53nmrFhMJenJW0kEUi0qvk8YU6bjTIuxOr2rdZPbMX1WsYYgMBUwA8tdsGCrKb3UbFXRcX97
	AmikZIQeeIQZAkkZWQRyKs0XykfLWzCuAWft19cDAFY5yVci7aq/YalqrB3CfOQwnnPGRiHs1j7
	lyqeRyukaTCh7Hn6gd8wODjqbAwh3P5lJkaVv/toyLMPSh7M+t41PDUpLu8iZ5SE2bD36vMVOkr
	tnlFTsJVG9C/vK1L3zHHopMFHruImTy8ig3MYgKAHXBepXWUm4MfeF11t9uU3gYYyFBKPclwDVM
	U9MpjKDJd0MePhJF8oLzxd95tuORpjHlheWa2qD1XMcSR11iuvrJbfw2j88D8f4dcpNliEjaM1u
	LnfXhEmSYsdttWeWpgB643ZsLaq8TaIKF8hvWebDYqYyqTkIA5OUiPmANRTsBZrHZZPPtsfrp8D
	69osd7OVlEwP89hHZEyZkOSl62/Uf4gy1bnwd9EuDoguRr6JM1vqWwVto9fu9s6UaYPam9Ttq22
	EJIMs3cnSL0BRhhXtDg7PNFDo4WyIQYCJzImVb5FMiQu5idOsoL3r6KOX3b336wXsSVTWw==
X-Received: by 2002:a05:600c:46c9:b0:4bd:c706:71c6 with SMTP id 5b1f17b1804b1-4bdcf895a1dmr457433105e9.7.1798669872247;
        Wed, 30 Dec 2026 14:31:12 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm376564345e9.0.2026.12.30.14.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:11 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:45 +0100
Subject: [PATCH v2 10/15] clk: move the protection a clock carries when it
 is reparented
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-clk-ccf-range-fixups-v2-10-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3986; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=VH17PqiRutKnOuBnn6A4d+SJJ0+fcIST0HX8W9IsdWw=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVISL6+aRU3YuefHpS3hOn+F1ncGLV75PfrjSaFLX
 5g7ojdEdZSyMIhxMciKKbLUcFeLv5PU+jJrus5tmDmsTCBDGLg4BWAistUM/wN6+aNZz2QfPy3J
 qL450GHjckGPuAhpm9D/sVUvrurH7mb4X+wTKZT5XyNSLon1+qdlJ5vvTXwaultbklHkxsKkTQ4
 lfAA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143113_941197_7CD8C79B 
X-CRM114-Status: GOOD (  18.40  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A protected clock also protects its parents. When clk_hw_reparent() or
orphan adoption moves such a clock, the protection does not follow. Move
the protection along with the clock in clk_reparent().

Fixes: e55a839a7a1c ("clk: add clock protection mechanism to clk core")
Cc: stable@vger.kernel.org
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c      |  6 ++++++
 drivers/clk/clk_test.c | 58 ++++++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 2372b53995b1..5751e9b6d1d2 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2147,6 +2147,12 @@ static void clk_reparent(struct clk_core *core, struct clk_core *new_parent)
 {
 	bool was_orphan = core->orphan;
 
+	/* The protection on the clock moves with it to the new parent */
+	if (clk_core_rate_is_protected(core)) {
+		clk_core_rate_protect(new_parent);
+		clk_core_rate_unprotect(core->parent);
+	}
+
 	hlist_del(&core->child_node);
 
 	if (new_parent) {
diff --git a/drivers/clk/clk_test.c b/drivers/clk/clk_test.c
index 91656f3d987b..186cc3bbce1d 100644
--- a/drivers/clk/clk_test.c
+++ b/drivers/clk/clk_test.c
@@ -1624,6 +1624,63 @@ static struct kunit_suite clk_pass_through_test_suite = {
 	.test_cases = clk_pass_through_test_cases,
 };
 
+/*
+ * Test that the protection of an orphan follows it to the parent it finds:
+ * once registered, that parent cannot change rate, and releasing the
+ * protection releases it on the parent too.
+ */
+static void clk_protect_reparent_test_orphan_adopted(struct kunit *test)
+{
+	struct clk_single_parent_ctx *ctx;
+	struct clk *clk, *parent;
+	int ret;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+
+	/* The clock is an orphan: its parent is not registered */
+	ctx->hw.init = CLK_HW_INIT("test-clk", "parent-clk", &empty_clk_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Protect the rate of the orphan */
+	clk = clk_hw_get_clk_kunit(test, &ctx->hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, clk);
+	ret = clk_rate_exclusive_get(clk);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* Register the parent. The orphan moves below it. */
+	ctx->parent_ctx.rate = DUMMY_CLOCK_RATE_1;
+	ctx->parent_ctx.hw.init =
+		CLK_HW_INIT_NO_PARENT("parent-clk", &clk_dummy_rate_ops, 0);
+	ret = clk_hw_register_kunit(test, NULL, &ctx->parent_ctx.hw);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+
+	/* The protection applies to the parent: its rate cannot change */
+	parent = clk_hw_get_clk_kunit(test, &ctx->parent_ctx.hw, NULL);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), -EBUSY);
+	KUNIT_EXPECT_EQ(test, clk_get_rate(parent), DUMMY_CLOCK_RATE_1);
+
+	/* Without the protection, the rate of the parent can change */
+	clk_rate_exclusive_put(clk);
+
+	KUNIT_EXPECT_EQ(test, clk_set_rate(parent, DUMMY_CLOCK_RATE_2), 0);
+}
+
+static struct kunit_case clk_protect_reparent_test_cases[] = {
+	KUNIT_CASE(clk_protect_reparent_test_orphan_adopted),
+	{}
+};
+
+/*
+ * Test suite for the protection of a clock moving to another parent.
+ */
+static struct kunit_suite clk_protect_reparent_test_suite = {
+	.name = "clk-protect-reparent-test",
+	.test_cases = clk_protect_reparent_test_cases,
+};
+
 /*
  * Test that clk_set_rate_range won't return an error for a valid range
  * and that it will make sure the rate of the clock is within the
@@ -4171,6 +4228,7 @@ kunit_test_suites(
 	&clk_orphan_transparent_single_parent_test_suite,
 	&clk_orphan_two_level_root_last_test_suite,
 	&clk_pass_through_test_suite,
+	&clk_protect_reparent_test_suite,
 	&clk_range_test_suite,
 	&clk_range_maximize_test_suite,
 	&clk_range_minimize_test_suite,

-- 
2.53.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
