Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD756606A69F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 22:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2xNsYNJJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EWZ4LrTv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=SrvDyq4gB1AVw44XZ+JY2JrgPhL5jIPuNGuhfajqD28=; b=2xNsYNJJYAvMuC/idZHRZOSgbO
	vWO8GMsKxoH+OGeb/ulvmTKiSlT4KGy2QNIOX15ZCMtuQ3ATcRLUmxV5WZQlISOu0w+4NUJa5KeYT
	rLUYJpMWMCDmceXTJ0Oc3l6d4kZkOd2yFy7M9D281xE6v+2+4QKD4aQ+M5zOTbSS2xnFbhqi7Djiw
	JdZlWGiHweHoNpWFwoaAe+sL8O1ttnVt5nn28HWiPX4NTe/TcVSbSXlYSrVyEsgKedm+yDv0fNTku
	s9g68G3tz5C8gygYdzUHPQWA/BC+Alv4EpQOWWWzFLdkuBhVw2/blYhafm8whcQ1qq5a2tItbJVAS
	BHN6WTpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2CK-00000006V0b-2VSd;
	Wed, 30 Dec 2026 22:31:08 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2C7-00000006Uoy-0gry
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 22:30:57 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so3782138f8f.1
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 14:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669853; x=1799274653; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bfl+Zpd8V1SBv+cAdRG+TLeKXA9t+0Z6xWeVztsDTvE=;
        b=EWZ4LrTvDb+39H2XpV+FyuIyACUII8XKACF9VIb1sBNcpKM8wnr7PAx5KXqsOfzkHP
         TobQyxbGR4tdmpPSD5r7lGZQpd6KsTSVMqSTw4OsqEagqlIyY0bpuYW54eQZJ8Vy38KY
         KfyMni6shCWT+u2n8dULnpu9z2x1Cx/KKiGuxOI02cx/IBAHQYB97fTN9aRF+ZGZmyLT
         Wh4kSDPnVFlFTXB5ZwtX+zziPo+LH65EmzPz7ve8e4U8qqvYcv/JOC+vuCjP6QQ513EO
         5qo24nlFQnPtGH70uMFHbhrphJ7ttNnWNI1iXk0ZmDsPPxmYH7rRrBsEbK6O/8BS5rhU
         m4CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669853; x=1799274653;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bfl+Zpd8V1SBv+cAdRG+TLeKXA9t+0Z6xWeVztsDTvE=;
        b=UgvufQQnaRYH4Evio0RuFmbRbpXPQ4Z9f3i8NEUAL/2100toP3gz5pfzkKWem2jJYh
         77dV8xpYUwjRX83DVQvZ4EublVDwhHIKLqQjkeEhj2lIJDTqmwQBIIzycrqpFXOB88+4
         PV/WEGLvh59kLtPeVWm3Ic8oTeHBQXRbwZPZkQ+su9hZEP+OPrAamNGfXvg7MjV13PRR
         P5ukeLCrT9i3CX+h7k1KBvKj6RG3kOoI1NAxue9Hc+w3CMx/WWZkiEnBdmF8rtkcp2NA
         mASrtBwlL1i3OJogxhsDq0aP/WO3azEADai8SXOt5kJjoidIIKoevdt6SHbKUu9oB6uY
         Pv1g==
X-Forwarded-Encrypted: i=1; AL+hErEFhHnBgwlpx7AioOVkVDnl5IztFZ2y7MwVnHwgurbMr424WaWy84E2wLYvOHa/dy71U/EAvz9N+ZIGmbv1@lists.infradead.org
X-Gm-Message-State: AB4q+uGNy4bnoxremGUDPZgzXvJn3yNOl4EXbXu51Lt86jzhbcqyOy52
	H8qERk64R0n++j45XFmEQXqc2Ko+02N1ZzHdRh26IBlPrQuhdZGT1XTanOauJ/8UqLk=
X-Gm-Gg: AZFdTZdCgVNh3OULtNcRn6SA/YEwW/OR0NDxzDvRvE26IZbmI1F45BiVTXMJlAV7fwj
	bK7tIwVKBbJjrl+Te8UQ7e1deiu1qgj1wValCnDeUHomezLPFd6Ni+3dhyEg9V2hZZc7oIZVAwm
	15FQxgjL+bYKM9K+J/Bbw4fQgxDuLuE6tsafnrMfkoDm80JlFM9ZBxUWdumIn8UgbT4b0YTkePc
	G3TDbPiTZZyIrDBR3Lal41c2fcnlpimNi06swUKCKiOogr4gsv1buBqA3MQQVNonGm23xg51rVi
	b1qCUvkhKeeOQrhch+Yl/Pne1HRVh+Yh4pcW/sZYdTFy5gKIhz+jmaMUVbhD7fB62uUsM3fIYjg
	n0WxaNIyWi6e3AYEa/N8iaGoVz0P2pz5Cnw7g9jcZuOQJOQ3p7ojses5jHLHSV5qmslwex7OKzE
	cTM20PlwpPiBesCqpkRBJfFc9rCDMfWDxngq1pXAKHLxShn4dSJCDWhvROQr2RfxJ9u9S4yXrqk
	chC7BnzebCS7FefreK2a3EikCfmvgVpA0IyuxLcenXb4taSQboPdRUmkzrkSeJoa9BcgkzI+ZGH
	1QWZhdbWfq4u9vyoODCfwZG+BuMnMgimomBjntiwMCApsW80RkZtblhgVI8uU9mOnT9oIg==
X-Received: by 2002:adf:e189:0:b0:4ed:86d:59e3 with SMTP id ffacd0b85a97d-4f00e1d50eamr43582226f8f.46.1798669853103;
        Wed, 30 Dec 2026 14:30:53 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm53498252f8f.10.2026.12.30.14.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:51 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Subject: [PATCH v2 00/15] clk: core rate propagation fixes
Date: Wed, 30 Dec 2026 23:30:35 +0100
Message-Id: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNTQ6CMBBGr0K6toYOoODKexgW7TiVUaSkBSIh3
 N2CB3D58r6fRQTyTEFckkV4mjiw6yLAIRHY6O5Bku+RBaRwUqBKie1LIlrpd2n5M/ZBVgSlrTI
 wCChitfcUzT57q38cRvMkHLatLdFwGJyf999Jbbk/F5OSqcywUIVOc322+dXouWXj6YjuLep1X
 b/8wu7szQAAAA==
X-Change-ID: 20261218-clk-ccf-range-fixups-9e28f932bc2c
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4343; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=XOAAbL3mjCQwoXDBiVOLlHnbfCTvwTW5hUp0WN1ALFE=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZLtUvpeWtER88U/Tn1YeevBYYMpXwSn/2pfeGrNg
 fZlpkFGHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiIXDXDX/HZpx4uLPvS+87m
 sKP0mXKp+8Jb3CQ6vvHoyb5SzLYxkmdkOHZjNdeX6rms8dKHahznvMt11vheLcl3OPzj2eAw1W0
 72QE=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143055_277939_3B4B2C14 
X-CRM114-Status: GOOD (  21.59  )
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
X-Spam-Status: No, score=-23.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes problems in the clk core that I found while working on
the rate propagation topic discussed in [1], [2] and [3], or that the
review of v1 brought up. It does not change how rates propagate. The goal
is to have a core that behaves correctly before more is built on it.

The core assumes that a clock with CLK_SET_RATE_PARENT and no
determine_rate() runs at the rate of its parent. This series relies on it
more than before, but a few drivers did not respect it. They are fixed
here, and the core now gives a warning for such clocks. I only searched
the sources for them, so other platforms may still show the warning.

Things to be aware of:
- clk_set_rate() and clk_set_rate_range() can now return errors that were
  silent: a range that cannot be respected, a rate that cannot be rounded,
  or a parent switch that the hardware refuses. In the last case, the rest
  of the rate change is still applied.
- clk_get_rate() can now return 0, for unknown, when a clock cannot be
  resumed to read its rate. Before, it was a guess based on the parent.
- A clock can still keep a parent that is unregistered, for example if the
  clock is protected. This only gets a warning for now. How to handle it
  properly is a separate topic.

Tests:
- KUnits.
- Runs on Libre Computer AML-S905X-CC V2 and Khadas VIM3.
- The mtmips and Rockchip changes are compile tested only. Tests on
  these platforms are welcome.

[1]: https://lore.kernel.org/r/20260327-clk-scaling-v8-0-86cd0aba3c5f@redhat.com
[2]: https://lore.kernel.org/r/20261021-ge-clk-lcm-v1-0-246cc35b5ffb@bootlin.com
[3]: https://lore.kernel.org/r/1jtsmch5id.fsf@starbuckisacylon.baylibre.com

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
Changes in v2:
- New patches 1, 2, 3, 7 and 15 reviewing sashiko feedback.
- Patch 4: add Fixes tag. Check the clk pointers in the tests.
- Patches 5 and 6: split from a single patch.
- Patch 5: clarify the req_rate description (Miquel).
- Patch 6: do not record a request on a clock that another consumer
  protects. Fix a use-after-free in a test.
- Patch 9: correct a Fixes tag, document a limit of ABORT_RATE_CHANGE.
- Patch 12: report the real rate when the PLL does not change.
- Patch 13: add Fixes tags.
- Patch 14: correct the recalc_rate() description (Miquel).
- Add stable or noautosel tags to the fixes (Miquel).
- Collect Reviewed-by tags.
- Link to v1: https://patch.msgid.link/20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com

---
Jerome Brunet (15):
      clk: unlink the registered clk from the consumers in clk_unregister()
      clk: report a rate of 0 when a clock cannot be resumed
      clk: return the rounding error from clk_set_rate()
      clk: apply the range of pass-through clocks in clk_set_rate()
      clk: do not take the current rate as a request
      clk: only record the rate requests of the consumers
      clk: do not follow a reparented clock in clk_change_rate()
      clk: use __clk_set_parent() to switch parents in clk_change_rate()
      clk: report a refused parent switch from clk_set_rate()
      clk: move the protection a clock carries when it is reparented
      clk: ralink: mtmips: drop the recalc_rate() of peripheral clocks
      clk: rockchip: cpu: add determine_rate() to the cpu clock
      clk: meson: drop CLK_SET_RATE_PARENT from the read-only vid_pll_div
      clk: warn about pass-through clocks with recalc_rate()
      clk: warn when a child keeps its unregistered parent

 Documentation/driver-api/clk.rst   |   7 +
 drivers/clk/clk.c                  | 313 ++++++++++++++++++++++------------
 drivers/clk/clk_test.c             | 340 +++++++++++++++++++++++++++++++++++++
 drivers/clk/meson/g12a.c           |   2 +-
 drivers/clk/meson/gxbb.c           |   2 +-
 drivers/clk/meson/s4-peripherals.c |   1 -
 drivers/clk/ralink/clk-mtmips.c    |  10 +-
 drivers/clk/rockchip/clk-cpu.c     |  21 +++
 include/linux/clk-provider.h       |   5 +-
 include/linux/clk.h                |   4 +-
 10 files changed, 584 insertions(+), 121 deletions(-)
---
base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git clk-next
change-id: 20261218-clk-ccf-range-fixups-9e28f932bc2c

Best regards,
--  
Jerome


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
