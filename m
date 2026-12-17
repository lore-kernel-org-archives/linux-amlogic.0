Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19490606A31D
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 12:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XmbUjiku;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=kWCnaEvD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BTOJads/ijtc62JMKxhtI2HS3nilbk53Wu/Z2TdXiZk=; b=XmbUjiku1QGrNBybfyFVVQ6PGt
	nlo6DT3qhhCJV44njdsPyeVTtPjWCPS1qbDGOoOa7vSmTcgx6c6gGyDhiBh4IjLaSmHnlYZjT+oJu
	FRAumv6u0chEWRZBROX+IP7NvshEpP9ZdCmZVMZmRTHKG6jwO6JesjXnWBES7+ttMug51gcl4FsIA
	mH4SNIKT598MsXAdAokDO3Xq9AEf5uErTOIIJTHsneuW0Eg0Zqct1EyMdJ8xrcXhBQgJnji19UW9I
	YZm0p+WbvRgyZ1TJ+u9iUgmUdAkj8h/SOkAUPdOfAiXViXUVwv9Rs4GRPaxtZfVabTrMST9UXRZ+V
	nmlVcItA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAgJ-0000000GjL9-3EV9;
	Thu, 17 Dec 2026 12:33:59 +0000
Received: from out-161.mta0.migadu.com ([2001:41d0:1004:224b::a1] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeAgE-0000000GjHz-46vd
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 12:33:57 +0000
X-Envelope-To: linux-amlogic@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=A3UZCRlNQtj4c/6phQ0YNM/ZiicDS5jzTdjCZb9MnP4=;
 c=simple/simple; d=daika.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797510832; v=1; x=1798115632;
 b=kWCnaEvD1Y/uJybMyQZJRfNFyakvpRhgzCObk0kX35/IvsxhtQT6MA2qJVkUbO0At3uHrM0E
 059E3jIYhu7dTk6ZnYg82xqof3QQ4UAq0ku0fWiwPuMvTwpGEIi5jztQcnEPhDyE99WW1/fr97C
 PgGiQEehQo9lRvtX0XGJZOMjxy5O4GuxDRV5Ho8Fg1R2pC+kqxc/Zr5/GclaV3QIMjJrstn9Ur5
 +CiM9gW4maJGVvCziovAhLUKhHDJX8PCdCmfX0mM0MIc6xJ4nFE5lpS51jyvTv48ddCfdq4vxA3
 baaSsZiwosS2nrftcqWkxGKjZOuZ6XEvfbOgfolYqGMgg==
X-Envelope-To: linux-amlogic@lists.infradead.org
Received: by mta11.migadu.com with ESMTPS id d56dfca32b7d9850;
	Thu, 17 Dec 2026 12:33:52 +0000
X-Mizu-Trace-ID: d56dfca32b7d9850
X-Migadu-Flow: FLOW_OUT
From: David Lishchyshen <david@daika.dev>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: David Lishchyshen <david@daika.dev>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 1/2] dt-bindings: arm: amlogic: add Xiaomi TV Stick 4K
Date: Thu, 17 Dec 2026 14:33:13 +0200
Message-ID: <20261217123324.454337-2-david@daika.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217123324.454337-1-david@daika.dev>
References: <20261217123324.454337-1-david@daika.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_043355_168642_D270A394 
X-CRM114-Status: UNSURE (   6.37  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add compatible string for the Xiaomi TV Stick 4K (codename soul, model
MDZ-27-AA), based on the Amlogic Meson S4 S905Y4 SoC.

Signed-off-by: David Lishchyshen <david@daika.dev>
---
 Documentation/devicetree/bindings/arm/amlogic.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/amlogic.yaml b/Documentation/devicetree/bindings/arm/amlogic.yaml
index 3c732230bfa13..3a7c488e38441 100644
--- a/Documentation/devicetree/bindings/arm/amlogic.yaml
+++ b/Documentation/devicetree/bindings/arm/amlogic.yaml
@@ -260,6 +260,7 @@ properties:
         items:
           - enum:
               - khadas,vim1s
+              - xiaomi,soul
           - const: amlogic,s905y4
           - const: amlogic,s4
 
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
