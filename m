Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DA0606A32F
	for <linux-amlogic@archiver.kernel.org>; Sat, 19 Dec 2026 09:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F17UNiuC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u0eLrYv0iP/MSbLa2dHdkxYwDSudtLFAhTHI+cpY1Ak=; b=F17UNiuCtPD8f5tInCYP0zJ54i
	CPb3ynlXOAczVQMsfvytZlfQ7xaL/BKIZ0gfMUGJ+92Rh2Z4Z3cCBgGm3vDb4oQs2JKUo3E08a27a
	7cqaKdKKGoPN69bjL+Rwz8mDkKVUDY3RNyrC8TRN+pWS4aEkTWppLzwP5zRyYOvd1PKZrCzzTXbGu
	y7kk1Vyx0iQkr2WifP7KOM4SXSdy5WdKV2SVHHRsD9ZFDOA8ap50bsckuJG1eKkr9mW39el8Kr2vw
	1SSKVyDFBMfHwjSePTC2HCQB8WUZFMnF6TYz8emnHT+a3CJ8CTNCKwkfqK6LMZj4D7ad3w+cm7HOy
	gGoqsm7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqtn-00000004XtW-3SqR;
	Sat, 19 Dec 2026 09:38:43 +0000
Received: from mail-wr1-f42.google.com ([209.85.221.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeqtd-00000004XmE-09yJ
	for linux-amlogic@lists.infradead.org;
	Sat, 19 Dec 2026 09:38:34 +0000
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef5a425c76so14464f8f.1
        for <linux-amlogic@lists.infradead.org>; Sat, 19 Dec 2026 01:38:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673111; x=1798277911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67yYr05x/X5bn3MvO6YfLbHCZ2UMKxl0tXhY4iNr8hE=;
        b=En+kYSaEv5cZJG/UdIxQkKNfTBFx9nEDCsLykE+nhNRmkfwy5zOz4OYX/iJaAnJdg+
         w0BH4ibH3akhCBNlP2ahUEXu7ivzsc+itAVhO9e2W9iHruEUZ9hHOgbGURJb+nOVr+Vx
         U4QPh26N1AGRJ9R2jPVjkQWouGMw4Xh4SKACBq9DA1XWGZUYEEfErm//6FQI/r/O6mqO
         6f+0QnJT6cvky0zwtq2zSYb43XYw67kzMzv84QXnOPRoMnwgV3VKEPlLyBh6ZiWgP84O
         x3TWdmo2HPOcnCqRr8r+Dxey0McRGN7ovYUymq0llKMudqNoXiGcXy6OIvDJuNM4N6VR
         BzPQ==
X-Forwarded-Encrypted: i=1; AL+hErGmU9NN9tAJfi+F3u5IK6Hbn3VMLuZNnMt89fo+pZKYQ0JL2a7Z9WowpFXzglLduZSxk4aow5BxXBHsAe4G@lists.infradead.org
X-Gm-Message-State: AB4q+uHt9PK9UMF2yL84AMjhbz/wZWd8s9eIrfTVzbxy9Woq2AvxXNer
	ZtnEN39kwb3EWNn1NR5gIoDpe3b8KK8/ilxeDanutDL1JcNgNwoT77McNR9W1t3a
X-Gm-Gg: AZFdTZc7wQBQo/LZEYlGIuFSLN0nUH/cyRuoGLtefNm9lQGCDUZXfN1pPsxYYfMNaYe
	yKu+Rp1xZE9KWYu2jDI4k6kTGvu5WsTZzDL0g0FoT7UnxzMFonggK792pkJXCiuFuvnewrglLKc
	SSMFOfbPD1m4u7StzzItwyT6vCawMYj679xSi5toNRVPnkw9l0QeKfXGR78cz12b3X8ZtU2ztGT
	1c1OHdETc+wmSqTLmix6p1oo/3Y45wrOTpzNPh0OQLJIFIQkK2CJSviQDIGmI/o49Es/tVee0gA
	pNIej+4rCG26e5gXy+nT0UqdgtgtozsYAVsEcWRPzJDsUUPRx4wooHFerHxSGQWe4uTrU+dw3wn
	PhTj82yeglQNQuB0hEf4EQbwyGvqgxuBKHrrR+ItvxFZtvMYg3GbilN+ae7Udp/Xndj2XafqNyr
	MTkY29ZUXtblMRwW/otxS+IZgpp7MJMBGZZ66BjpBp5o0IT83WtPMsrdrO8T0TZD2PLAAjYiPFZ
	ujHO8KtdaT6b78qqdzXRyRiSrT51IxnHuyXUpsQ4TBU+Au9kdDCBCuyMcn5DD/b47whF66ZUACI
	wLr4tCQSeoIyuNEjoJajVnHghrG/OJoH7SIAiNnmwbYEMiQJaeiljne9tMzmB7fxAv4rEsRXGdO
	b9ZC4M1Zcvhf47QxrdgLSB97nDv4ynqXVEO2jfUdfvwdKusw=
X-Received: by 2002:a05:6000:25ca:b0:4eb:e7ec:4119 with SMTP id ffacd0b85a97d-4eef6adc635mr1423315f8f.22.1797673111213;
        Sat, 19 Dec 2026 01:38:31 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm3079595f8f.26.2026.12.19.01.38.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:38:30 -0800 (PST)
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
Subject: [PATCH v2 3/3] arm64: dts: amlogic: t7: add the clock measurer bus clock
Date: Sat, 19 Dec 2026 09:38:27 +0000
Message-ID: <20261219093827.1038690-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219093827.1038690-1-tanure@linux.com>
References: <20261219093827.1038690-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_013833_121570_B2F5F362 
X-CRM114-Status: UNSURE (   7.99  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The clock measurer node has no clock, so its bus clock gate is turned
off at the end of boot. After that, every clock in
/sys/kernel/debug/meson-clk-msr reads 0 Hz.

Fixes: d0a92020bb87 ("arm64: dts: amlogic: t7: Add clk measure support")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..a44fdab1cd97 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -738,6 +738,7 @@ pwm_ao_gh: pwm@32000 {
 			clock-measurer@48000 {
 				compatible = "amlogic,t7-clk-measure";
 				reg = <0x0 0x48000 0x0 0x1c>;
+				clocks = <&clkc_periphs CLKID_SYS_MSR_CLK>;
 			};
 
 			pwm_ab: pwm@58000 {
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
