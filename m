Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BF7606A327
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 16:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z3GlEbmo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FjM05TOx4IcX/uT/zprcFA5J1YHCsic4lDv+tmG+TgU=; b=z3GlEbmoHXRBecZYx8VVkzIilJ
	cd/LBFmjAboMhKgJxqxJ9MTohKaBb8tbdCeq5H74WOxuAWkKFuD5Z/sEwLf9LwfbRTIODeBKFfbbH
	u3/1d4qARZLurov69sq2mVFnOdW3MNaOCoBgLoMmh7EMPz92+OyPzn4CIiS3TqDou/jBulFhGz6SN
	Qec1CoSJPMTUcC2ls4/GZo/qtq5Y+osZwDREptVsmF1+hk49JvhJYlHv7WWeuCu0IannqEw4q/Lcz
	ITxn5pgbFw9CmX2XejCkJIo06xBqiL/GSub5z+Y/0SboTYaL6CHIe4smMfVUH1Bf8ffPnyfjg7C47
	II1gbiXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrcp-0000000EKCR-1eat;
	Wed, 16 Dec 2026 16:13:07 +0000
Received: from mail-wm1-f42.google.com ([209.85.128.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrcm-0000000EK9k-1Cgk
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 16:13:06 +0000
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so20569815e9.3
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 08:13:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437582; x=1798042382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3/fTmqEcem4uYsptCOUwHN6Bvh7Ghh/FVWnBWTuF1V0=;
        b=0uMxwRYtY1rRPy6nK699FvOcuim/WbBdG1/J9/fwM6eyCIPqPIqSDBX/XivLKH+qqD
         nIv/TUl4T2hct4bnbFMAQhLSpyx4ZdZMwYEKi0dIAHG4VlTldzFul7YcmBrhPiAA5zLX
         Tmxoml4vJ6Sqy6EvXyDf/ooxpZyxvcyxvEG1Qib0mWGr74FBPzTuihXAi+hF+MgyatpT
         F+ets5SfwPPu5QgBSO1BqTJNnZuWj5VzRfc10epFmyoDJiw6VflDHBG4XgVp3TpL+MG9
         I8mtK6ua53VpNu2kwhLKqgSMahVjjBCYO5GCWwYQ3zIZCSG3/0oHwuu/6XnA1M/XZ2nD
         gaTQ==
X-Forwarded-Encrypted: i=1; AL+hErGIPyfFzWXR10lhKOr1ZJYuGgQa/lmoCvB0Oh9Q+cMc5HA3CWhS/sYr4uFdkPND64qOVbI63MBoGqQVmIzx@lists.infradead.org
X-Gm-Message-State: AB4q+uEPs5jvlWjzP94TflnVnuto70zCBNYNXmopcSONBomF27y85UEE
	EyB/vmehu8OqJmuQK6I0t2IS4Zp9cf6S1H2Xw4/xW1eT4IQZRqaOj8vc
X-Gm-Gg: AZFdTZeoL+NlFte6uscGtoAmsJYKa+St/oC22kphUaFtXTew6IfDDZr8Z8ncplyfNvl
	SeFVf3raI7Vlg6Skug3zFmx/Rt/G+D/M5jIxnWeUnXGXILgjWjD1AsFgk9mPvXXBLcDuZ/he4YW
	/rWUtgvaQb/Jzcrj0lOsIi7Lu1mmwjvJ8lbqix/jNT3S5eBgpujL82t3LF0O/v12v4RPhln4EqV
	qzsynyNaXDLqaVB+cYpqNLI5NSRZafxwrVfX4e8eWfJzkib6vTgt322qFATZnoFQwL1xBf58KZ9
	06INrFdRsjUWzDS0Dz0BiyiRBWCKDHvxBoinbQSnPb0k8VHMbDoUktxaX2AK3FydJ4iC79oIIUN
	TgcoYewGcGwv4J2LC+bBikAnI9p1nTcE2AvbrCiVYsouN+Y6TUfkgxoDpl9XstM8ODBAFD8tc4f
	ntuKlFzTbQ7jO4rJ7f0+5ysvGwxWbkrKWWyht14kx2LO9RsWADuGrs4ylmMk49MTuuv7Zy1qa0i
	bpZZUiFGY2emE5qxYFFwPV8DhwLfLRNdMjufxyMIZL7ab3tPNB6uPUJTbfzMmFkGAsP+lDBMTA9
	YyHYVTr6j2QlXvrs/T3UJGU26t9PhAkQq+HrGx2vRyUlHhPxx/U9WEOvSN4UxY+HRO+ovXMrH9S
	nJS4MwVydBUKUKQjcVRdXelmKvzNBHBNqfan78fPGiPWapA==
X-Received: by 2002:a05:600c:83c8:b0:4bc:3209:9983 with SMTP id 5b1f17b1804b1-4bd93488a6emr50150615e9.3.1797437582217;
        Wed, 16 Dec 2026 08:13:02 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm146677675e9.0.2026.12.16.08.13.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:13:01 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 1/3] dt-bindings: soc: amlogic: clk-measure: add the T7 bus clock
Date: Wed, 16 Dec 2026 16:12:56 +0000
Message-ID: <20261216161258.1715473-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161258.1715473-1-tanure@linux.com>
References: <20261216161258.1715473-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_081304_329896_536BD5ED 
X-CRM114-Status: UNSURE (   8.62  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the T7, the clock measurer registers sit behind a bus clock gate.
The binding has no clocks property, so the gate cannot be described,
and it is turned off at the end of boot as an unused clock. After
that, every measured clock reads 0 Hz.

Only the T7 is known to have this gate, so allow the clock only there.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../soc/amlogic/amlogic,meson-gx-clk-measure.yaml | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
index 16893f427532..be5955e14559 100644
--- a/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
+++ b/Documentation/devicetree/bindings/soc/amlogic/amlogic,meson-gx-clk-measure.yaml
@@ -36,10 +36,25 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    items:
+      - description: bus clock of the measurer registers
+
 required:
   - compatible
   - reg
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          not:
+            contains:
+              const: amlogic,t7-clk-measure
+    then:
+      properties:
+        clocks: false
+
 unevaluatedProperties: false
 
 examples:
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
