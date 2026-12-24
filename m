Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E69F606A69A
	for <linux-amlogic@archiver.kernel.org>; Thu, 24 Dec 2026 06:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TJyT0Qip;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=he6gbemT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id
	:Date:Subject:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7mGg0AYVPRfvDi8pZF6xWp8gOGIvLjyxFFx6dLJFaGE=; b=TJyT0QipvyN5n55N1cfOjZ/XqA
	U1GKKckNkbxJfDJdF5gJ3+yyf7An4kdH1pDfEx0FgT/aIxMoWtnkA5McvrMod81awqkIB7yC2oen9
	JoT+A3M5c55HRztZ4agT9cM0grmowzpM0LJFdQE9HloOi0dhVC4w5oYDQE1USgzaHe/1uxJEBanGB
	yOvshtaZfoWxsd20ZL2a+Iz51Tyo3q9l94uEA+GOqZpCKBnN/rod4N3WTi0Bweqb010G2c4ENA/vH
	G5MUigHttLEcVtqW0REKFIXV8Dyf4ZxALy2oY44DgJMdy4wmVOFTtu92PPdSLBf1rrpx/QTOUBlo6
	vlPzqs+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgchj-0000000EaNK-0rNo;
	Thu, 24 Dec 2026 06:53:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgchf-0000000EaMJ-0RE5
	for linux-amlogic@lists.infradead.org;
	Thu, 24 Dec 2026 06:53:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D79BC449DE;
	Thu, 24 Dec 2026 06:53:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798095210;
	b=Vv96w3IBTqH8gZ8MccNjAexfoWLxrNrT8N2SoqSBcQfkR3k621CPoh6ysc+HNxs4bSI6
	 g30ETbjYUsi2XYc869yeA3SA8qtZfiXgspVpxLFUJZl+EpeW3rX6v2TWSQWa+0Mx9ka2h
	 xcOYTZ5ul5cnXDqYf+6TO9lr/haAyg57ajaKcrNfc4eqsm/dagpsyIBOQ2v3/HgVps8on
	 cVj/khUmS+pq6YSGMMt9NByWoRuSOlDWu+PIRrcOKVYw2sp0RJx0APJaJE55no4Ji0m08
	 HGpxzRIKPlKafgWRw9j2SPGbPZSw1hZ0bkwNoPdStIq2hm8VotlPbQBrGIg7UU2dAOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095210;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=C6IiyIVaomDqH5EJgl1+BnohXf8bXMRDnxg9uN6IY+w=;
	b=upJ6SFYexR2JUJm/zze0N/XR1LT4dhV7k5kEOortv5YEmred7W1JdihQgbkYvm8nKdgw
	 iLdKCHn8oSgI1niIGLZFECkrBetzKXa2KEB7lapamssK/EaIrsi0ka9oKFpmn4q1PTuW9
	 s24ZJzdbS21jwvmjRjN3rgU+vs8qoWxiQ1uW36vfDYu02OurlDX8GFNZbsFmPxejS01TY
	 Cwa20QejRGuZy9qZs22zM8kQDaBBheqBkrZWuZbhZulxAOvBLG/G0puxXMxnwvngUjKQQ
	 RhIQb26pKMP3IPskv6chUTBku1i0TDDSezxMUJPCigZRXCdwowIz2G8R5h58n/qVA3Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 10DAF1F000DD;
	Thu, 24 Dec 2026 06:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798095210;
	bh=C6IiyIVaomDqH5EJgl1+BnohXf8bXMRDnxg9uN6IY+w=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=he6gbemT4CNkP8dk3H0SkNQwcFbLvTdzWh60YMAgPgq2bYjFg4zEEZZ7Yfrzjp/SE
	 cBSpOweS37VTtmcpl8CUqaRX0l5Mlk/jUEgyIVerYmLbd5oNP5UraeU7rNLu3I9jjR
	 irFfji8f9eiSaywDfmesrZjCL+HQArXYHFETM67+zcAlqEEy56hY6/1e7j3vgIqizV
	 QaOBw871TTQdTmBu7UVJH4RXGBSNmtz1ubP7v1lLkbEwumFCpWYmjkAU+BFB3xDHu5
	 J5akekZHI+4ecypN8tTWeg2GHinpEGyplAu8TQ13hrtPtwWuujcK+hHaLPwAAdsUbZ
	 AXS8vQIspypGg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 83396573C6;
	Thu, 24 Dec 2026 06:53:29 +0000 (UTC)
From: Xianwei Zhao via B4 Relay <devnull+xianwei.zhao.amlogic.com@kernel.org>
Subject: [PATCH v9 0/2] thermal: Add support A9
Date: Thu, 24 Dec 2026 06:53:25 +0000
Message-Id: <20261224-a9-thermal-v9-0-6b13e99ebd10@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAGbBLGsC/2XRTWrDMBAF4KsEresijayf6ar3KF3Io1EsSOJgB
 9MSfPfKoTRWvXwD30MzuouJx8yTeDvcxchznvJwKQFfDoL6cDlyk2PJAiRY6aRuAja3nsdzODX
 JAnGyHFAlUcB15JS/HmUfnyX3eboN4/eje1br9LdGy23NrBrZROdt1I66YPx7OJ+GY6ZXGs5iL
 Zrhib1SFYaCXYykdadUh2GP9QZDjXXBkl3oksZWsd7jdotNhdv12T4ReoOUAPbYPDGqemdTsEe
 IDr0DzWqP7R9WoHyF7bozO4+WU7Lk9thtMFSfNruCSVKgcmltCPfYb3FbYV9wAEymjZ5s9w8vy
 /ID3W35ZFECAAA=
X-Change-ID: 20260703-a9-thermal-f62cef6ea91f
To: Guillaume La Roque <glaroque@baylibre.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798095208; l=2851;
 i=xianwei.zhao@amlogic.com; s=20251216; h=from:subject:message-id;
 bh=Uyx3mDuDAlDgLT9JhrNbtre/ds2LQurM3X/pST7Sr74=;
 b=EQBS3TWMovIWpSgq4RA2fD5XLEulbihuc96RtppQzq9IuJD+ACF6thmt+i3D4iC8lCAIXEodQ
 sjSpjEpnWWsD/WjXJcrko7qrhksHTRF5HJOsyyxcg5wsvUup35c9w+s
X-Developer-Key: i=xianwei.zhao@amlogic.com; a=ed25519;
 pk=dWwxtWCxC6FHRurOmxEtr34SuBYU+WJowV/ZmRJ7H+k=
X-Endpoint-Received: by B4 Relay for xianwei.zhao@amlogic.com/20251216 with
 auth_id=578
X-Original-From: Xianwei Zhao <xianwei.zhao@amlogic.com>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: xianwei.zhao@amlogic.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the thermal controller compatibles for the Amlogic A9 SoC
And add driver support for the Amlogic A9 thermal controller.

Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
---
Changes in v9:
- Fix the check introduced in the previous version. By default, check whether the setting is valid.
- Link to v8: https://lore.kernel.org/r/20261224-a9-thermal-v8-0-a29f54d8c6b9@amlogic.com

Changes in v8:
- Clamp negative and out-of-range temperature codes before applying bit masking, and use reset_temp to check reset configuration.
- Link to v7: https://lore.kernel.org/r/20261223-a9-thermal-v7-0-c0caca5835c9@amlogic.com

Changes in v7:
- Remove redundant descriptions "bindings".
- Reuse existing register definitions and FIELD_PREP() for reboot time configuration.
- Improve temperature code calculation and ensure hardware reset is disabled safely during thermal sensor setup and teardown.
- Link to v6: https://lore.kernel.org/r/20261218-a9-thermal-v6-0-7e7896eff6c7@amlogic.com

Changes in v6:
- Bindings: rebase code, only add compatibles for A9.
- Driver: rebase code, adapt the exit code, and modify reset_temp only support A9.
- Link to v5: https://lore.kernel.org/r/20260910-a9-thermal-v5-0-892d798723e1@amlogic.com

Changes in v5:
- Check enable clock func returns and set the restart time of register separately.
- Link to v4: https://lore.kernel.org/r/20260825-a9-thermal-v4-0-d8fc9859cf22@amlogic.com

Changes in v4:
- Fix type error in comit mesage, and set factor valid value. 
- Link to v3: https://lore.kernel.org/r/20260821-a9-thermal-v3-0-0e7abf3941e3@amlogic.com

Changes in v3:
- Binding: add restrictive conditions for clock, and remove remove "amlogic,hw-reset-temp" property.
- Driver: add private data reset_temp instead of get value from DTS.
- Link to v2: https://lore.kernel.org/r/20260811-a9-thermal-v2-0-7ddc33b11b9a@amlogic.com

Changes in v2:
- Fix the spelling mistakes (clock-names) and reset-temp properties is visible to old chips.
- Adjust the clock enable sequence in resume func and remove the clock disable in remove func.
- Add the judgment on the divisor zero.
- Add description of support for over-temperature reset for old chips in commit message.
- Link to v1: https://lore.kernel.org/r/20260730-a9-thermal-v1-0-d786d37cba58@amlogic.com

---
Xianwei Zhao (2):
      dt-bindings: thermal: amlogic: Add A9 thermal controller
      thermal: amlogic: Add support for A9 thermal controller

 .../bindings/thermal/amlogic,thermal.yaml          |  5 +-
 drivers/thermal/amlogic_thermal.c                  | 94 ++++++++++++++++++++++
 2 files changed, 98 insertions(+), 1 deletion(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20260703-a9-thermal-f62cef6ea91f

Best regards,
-- 
Xianwei Zhao <xianwei.zhao@amlogic.com>



_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
