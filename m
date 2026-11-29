Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20526606A31C
	for <linux-amlogic@archiver.kernel.org>; Sun, 29 Nov 2026 07:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h6FvQTcd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0x8JZhj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version
	:Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kRQY/6wmHdxGq/SNfuEWRwv5VmNu4vUxrz0Al+Pm5PY=; b=h6FvQTcdfxqgkFQI1KK++1OP7K
	107NnBAOd7KG5D9MyL4gbkB9rCFF0hEQgZaptJFLIeUo5aVscn9PCYjqvfnoS24dtdxfF2vuj/+wo
	mOcpTXM9edf2PE1f4CTF7hHj//q19AkPsd1GWOEvfjLtoOlNc1h0DO+aUGe8AYcAJLA/b/i4HWsi5
	FNR5SQo4sqXzNdd8xUxPxCJv0z5fnGK0HhAXU81EiLjoM5nbgFG0VrRvNnRW0dUHJKceHSTfSQf7U
	zB24P5cQ3YqT8UmOW8ZjCO/MCZJZ3YV2a/UmzVf9wW1TqH0V8XYLXUxo5eu2AJXljvPc4N79FOxRn
	whxaKvGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZNV-00000001f3s-1dyD;
	Sun, 29 Nov 2026 07:31:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXZNT-00000001f3b-25Q2
	for linux-amlogic@lists.infradead.org;
	Sun, 29 Nov 2026 07:31:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 33B5A434B1;
	Sun, 29 Nov 2026 07:31:15 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937475;
	b=K0yGJUe32FMS3/febkIHdxqnxFr+BrVyqLSxVzy3hLk+7hiFH3huIcpbnYkWqpE0bcVT
	 Cc3kiMeLCYDst9M8VPqLMvy+wTenuIYGQCyruwQj1heBSC3y9u4ZSp92YzQSfUldZJwQU
	 y8BqiduRuOeus7BZKjVyJLleL/D+WcxRQTMq2igssTjkQxbdNrZHMv2nQNh5w0P3iL78A
	 S/y0C/6Ayg95/8PKHoTdWOI2twP+h+1KErqHpVKZNv7yVTz8V0ZPPb+O7cl8ajxBQypOx
	 LUCz+uL/nyGmc0B6HjYb4i71uBCpBZdhAsxstDjWemWvtmLFlxzJCNlELAsU7PggWJQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1EwG0xfUr0pj/ZjxXTbZP1AhMyVLHcP7ztavaQTk6Zs=;
	b=b9khFDyIZ5RI4nrZuy1o3Tx1CaqPm6uKiDZI1iFGYJKpEQ4lJYuiOC/Y2KeLkaAHiBUq
	 NzVgHTfqPpHqjLcsA/aXlTIe67UYu150kGOAIZ6Rz2ge0qgt8qsncCTWZKWF0K31Ixrrf
	 +ToWsZilWF4hw+BuSr1AdBgiT9WsHZjXjO0SRCUYvIoU8CdKq1rK+KAVGpDfrxUGhr8e2
	 /O1obL+oifBeMMB6dO5ccf71QFpUKi2EBZRE2JoYgqGxPU5r5Q/48mFVuOpkqYEx9/Own
	 Y23L0xu5xOaBtUFGfG/VGi4mP8lzQOvrzxKxsb62cRtREJfaM/SS6nW2vwhkt7xbmhg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D737A1F0089A;
	Sun, 29 Nov 2026 07:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937475;
	bh=1EwG0xfUr0pj/ZjxXTbZP1AhMyVLHcP7ztavaQTk6Zs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=V0x8JZhj1vvslsW+Rc9pfSsC1dKuQ5ZNhxCP6fo35W7fSyB5GgOleRIa3H+OoHtdJ
	 f8hHKMlpeZuLZJNn+PdUSZGjzxoxFAnVVbQyYGJkTH/Tr+46dY9zvkuZ7YMFm6fKbp
	 py0KXJ6E84o3FSKzb6Xn3rkYh3eN0ZvQ8LKZfnV4h45Hw2xgij7Mci63ecHz0rQZ9s
	 zdHeViJB8Pscvg12HIuC+/J71fllSeCrMRYZP9PdIkYsQUcCEBOTvJ6K1AmitMpF4Y
	 OpbVLQ/lD0K1DqoMIACBgtyo5lpJZkqsucPKn7aW42jFn1TC2a4ZJPDSHnzSl6hG11
	 qW2pjqwhekD1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 633E54E390;
	Sun, 29 Nov 2026 07:31:10 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:31:09 +0400
Subject: [PATCH] thermal/drivers/amlogic: Disable the sensor after the zone
 is gone
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261129-s2p-d95-v1-1-3618c6d48854@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDXRSqV1FbEoHYwF0kEk0rsrl
 l/yv3cDYyBkqLMbAp7EtC4JMs+gn9wyoiCfDKpQlZTKClab8FYLaQc0pTFeuwpSvQUc6PqemvY
 3H92M/f7OIcYH1xYDhGsAAAA=
X-Change-ID: 20261129-s2p-d95-19fe8388d5a6
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Amit Kucheria <amit.kucheria@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937469; l=2821;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=ilu4f67cwd67PEIeQR4BuPXRB7qhgkfhzQEYZFGdePg=;
 b=ey6wm5E4NvGwrt17e9KTvvlYxKYN6aEIIrNzrhqMmETp1wP5xqlsVRJZqGUmdjqluP+jInTYt
 k2IBgqC/hSkDoNK6btSjMTAUmusmWxJZ+sJi3GUYCLwUsFMrbUMAJo1
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The thermal zone is registered with devm_thermal_of_zone_register(),
so it is unregistered only after amlogic_thermal_remove() has run. The
remove callback disables the sensor and its clocks, and until the
devres release a polling or sysfs temperature read accesses the sensor
registers with the clocks off.

Enable the sensor before the zone is registered and disable it from a
devm action, so that the zone is unregistered first. This also means
the first temperature read at registration sees an enabled sensor.

Fixes: 421eda108e6c ("thermal: amlogic: Add thermal driver to support G12 SoCs")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/thermal/amlogic_thermal.c | 25 ++++++++++++++-----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/amlogic_thermal.c b/drivers/thermal/amlogic_thermal.c
index 5f2565d02829..8971c5304e5d 100644
--- a/drivers/thermal/amlogic_thermal.c
+++ b/drivers/thermal/amlogic_thermal.c
@@ -160,6 +160,11 @@ static void amlogic_thermal_disable(struct amlogic_thermal *data)
 	clk_bulk_disable_unprepare(data->num_clks, data->clks);
 }
 
+static void amlogic_thermal_disable_action(void *data)
+{
+	amlogic_thermal_disable(data);
+}
+
 static int amlogic_thermal_get_temp(struct thermal_zone_device *tz, int *temp)
 {
 	unsigned int tval;
@@ -336,6 +341,14 @@ static int amlogic_thermal_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = amlogic_thermal_enable(pdata);
+	if (ret)
+		return ret;
+
+	ret = devm_add_action_or_reset(dev, amlogic_thermal_disable_action, pdata);
+	if (ret)
+		return ret;
+
 	pdata->tzd = devm_thermal_of_zone_register(&pdev->dev,
 						   0,
 						   pdata,
@@ -348,16 +361,7 @@ static int amlogic_thermal_probe(struct platform_device *pdev)
 
 	devm_thermal_add_hwmon_sysfs(&pdev->dev, pdata->tzd);
 
-	ret = amlogic_thermal_enable(pdata);
-
-	return ret;
-}
-
-static void amlogic_thermal_remove(struct platform_device *pdev)
-{
-	struct amlogic_thermal *data = platform_get_drvdata(pdev);
-
-	amlogic_thermal_disable(data);
+	return 0;
 }
 
 static int amlogic_thermal_suspend(struct device *dev)
@@ -387,7 +391,6 @@ static struct platform_driver amlogic_thermal_driver = {
 		.of_match_table = of_amlogic_thermal_match,
 	},
 	.probe = amlogic_thermal_probe,
-	.remove = amlogic_thermal_remove,
 };
 
 module_platform_driver(amlogic_thermal_driver);

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-d95-19fe8388d5a6

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>



_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
