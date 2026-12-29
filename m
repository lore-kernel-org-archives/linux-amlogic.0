Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17C9606A335
	for <linux-amlogic@archiver.kernel.org>; Tue, 29 Dec 2026 11:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DS27guis;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=bw2UfbRq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cw61Vzjtqy/qgDgYCzfGaeqAbJDZ+sjZXOQ9xJmdir8=; b=DS27guisvnbHsXD87sJOH2Vk6r
	LDw9L1qop8qqdYqDj3l++h3Uxf/Fm7QOFl+Dt6/rbGe3v9vEuq3XrDEyhhS8KYVPl91O6TUWlrfUY
	B3qQ3LvRrfLqHOJrvDCDPEa3oeVomzohOjDRSU5AeAShZ5gkF0DADHZ7S+ZYB6J+vqAdNLZOFtU6K
	boCX5S2NzzHvV+pJ49/ZpgmKD2tXurEsMp5NkGHAbia+mC06AZErBjSX/GeiS0ZVm9bRzGCKgUtpv
	1Z8E3P/gvN6FmieBo2G7Rz3X5aaet0N9PBxlQ6L6GFrVX1fKSPHuFb8sZv40hLjAIxwf+krfeRJSs
	cAl6VBTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVfW-00000003tTb-2MbD;
	Tue, 29 Dec 2026 11:47:06 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVfS-00000003tPA-2LGV
	for linux-amlogic@lists.infradead.org;
	Tue, 29 Dec 2026 11:47:04 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4ef23c94113so3853792f8f.1
        for <linux-amlogic@lists.infradead.org>; Tue, 29 Dec 2026 03:47:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544821; x=1799149621; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1NNdsjPhcNTmSfT3fZVhdMxL7LI7mjc/6I2t0D3ZDX4=;
        b=bw2UfbRqjpvzopuwg5C/d3fkDpPhL5AMItBr7238ZiM/LEry1HKTgoq5vNOWGgmuTc
         E2NAoxFhZWoXsEasu4b1UaCN+E2c1QcQB/BjsVmszOGNPWQo1DxBmMgiU5LKlA/JzI1G
         rK0jmVuLIoDHod5mLSHQmPkZ5Njx4xkW8WaXqoZWh6sSFC4Q5OyXLxohxlubS8KET9Zl
         iTnDOpIZpAADLD0HZUo9CeryLK1fH+q68n64b/6SoQD05Rqo6o4D6ZqbMyCC949P93aV
         g0rjKlXPckfVAAJOwGZ3iMFP6loQUNgEEKyrRGb7ZH/ew1UP7+6UKIJV2njafsIRMCj7
         QFUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544821; x=1799149621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1NNdsjPhcNTmSfT3fZVhdMxL7LI7mjc/6I2t0D3ZDX4=;
        b=K0A+h0h3FzXmSpqqDh+sW9SPnKBDSdSasTs2wghepO5o/eOXiXazpfoBA7TdJ1hlvC
         7kF/P+/7QrlzpJug5s4PG0w2Dtx0eLx08hyLTfA5TI1zaPhg0sEJ/Khc//ezdwDJuLVq
         7UwPbu4+wE7GnmSaCVDrekWRYZVabY86IXRl+5l4F497ZDaXJ7rifVpObvyf11LRtzL5
         N6pqgn6DDR1Ug/5SCKCBwYAgIsKMbYWeg2dyhTVHYAgC69g16emqxVkBlhtH9PqjouXG
         BKmkWpynf6LVMrE6mYU+WB36Lz0sogiASZGWSdE0i1NBVon2hTV//xLOczVVSrUn5WzF
         Btuw==
X-Forwarded-Encrypted: i=1; AL+hErHMRzJFVlB9FUq2opLCwZVpLWHdlxEBvZ1ygMPP1A6Z7gwLlnnp8fIr42zo7JUAwqDkGQ24v9jRaavVB+BB@lists.infradead.org
X-Gm-Message-State: AB4q+uFgKIW68BVn5voH0YZwsrfF05z4z6+SqkG7YAtFNNf6ZUX1AcyE
	yEFboiKgf3+Epvhw8jgK1PVdxo5eHKC54cP28wu9gtIR7RwkYqZYCvEWemXxblYhV3Fx2Dw8xCB
	Wg9azj4I=
X-Gm-Gg: AZFdTZcFsOrhOXCjMLAtzBN37Ywg8b3xh74SB2qE99cE2AdA0xqS69kP/ZqA02lkgHD
	iOv+wFy6bekMsAkoIhI8UKb36xs+XRGMrt53lwAvfZQsLk4dOTSGFC+emhVO7vy14EBYbBskxtL
	E23CrQs5ecxw0T3nn3wjmpUKUsC0jeExVOBfGpTGWW/NJsmR254/8Cki1A29Hf4crnq8olYE5YQ
	I9eiIs7c6Lcxt8gwFqSETTkVBnmIGRjMCo0lVthd2GY6NZb942+O/Fv7KxKvXCIN2TfQd7uB0yX
	9VZhgxxYOlNzpjD9qx8Zmmkq4UbKKQETJ40h4C5d3RHV4ahWJ4y8w1UhoX56uZ99Fjnt5o1xVHA
	MEiEC+pmEO1VtOvsHgmloN3JLpvVFgcDp5w80YKYYO1qjKaUVa+chk04ZDk+owlYQWjFEQlBqXC
	qvJ1Wg/X6rJ1lOFVpUSEfflFCJQl4tLNHAf49AzM9V0y06vIIdp1KSeCQ1fqxqb/lgsrfUE0P+f
	cpjtCsULpPucELcMzdHpemslQq00CqnRUah9A+bIdibjIjZNCsgx7OXWXtNQKIwEINwCWUF9fn3
	yIH44nzasJs7YjDDsSjq2931w+MvplGl7vF5Mc9hZGUTB8mMEbgNaP6M7Sq1algVFX3d8TadoOt
	xJyvoRlbVsvDM79seCLO2g0gwegxJ39WLIaUCX8lzi8r83R3JZyqrsR2Ved37WwOCTCCThV1e/7
	mPuTw=
X-Received: by 2002:a5d:5d0d:0:b0:4f1:3c58:4a6a with SMTP id ffacd0b85a97d-4f13c584b0cmr32807488f8f.28.1798544820674;
        Tue, 29 Dec 2026 03:47:00 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52680858f8f.54.2026.12.29.03.46.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:47:00 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:46:49 +0100
Subject: [PATCH 1/4] ASoC: dt-bindings: amlogic,axg-fifo: Add S7 TODDR
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261229-upstream-s7-audio-asoc-v1-1-b92dba53f52e@baylibre.com>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Jiebing Chen <jiebing.chen@amlogic.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_034702_927031_9E1A5887 
X-CRM114-Status: UNSURE (   9.66  )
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The S7 capture FIFO (TODDR) selects its input in a different field than
the SM1 one, so it can't use the SM1 compatible.

Add a compatible for it. Like on SM1, it keeps the AXG fallback, which
the AXG sound card uses to find the capture FIFOs, and takes the
arbiter and FIFO resets.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml b/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml
index b1b48d683101..638b823fdfb0 100644
--- a/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml
+++ b/Documentation/devicetree/bindings/sound/amlogic,axg-fifo.yaml
@@ -18,6 +18,7 @@ properties:
       - items:
           - enum:
               - amlogic,g12a-toddr
+              - amlogic,s7-toddr
               - amlogic,sm1-toddr
           - const: amlogic,axg-toddr
       - items:
@@ -68,6 +69,7 @@ allOf:
           contains:
             enum:
               - amlogic,g12a-toddr
+              - amlogic,s7-toddr
               - amlogic,sm1-toddr
               - amlogic,g12a-frddr
               - amlogic,sm1-frddr

-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
