Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C8F606A31F
	for <linux-amlogic@archiver.kernel.org>; Tue, 29 Dec 2026 11:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b8PyOiIM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aS4RKumB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=flC4Hg3cWoiIFAzM/GWDhX5QPe+dNYgjDC0kqHn5NeI=; b=b8PyOiIMvSg0G28o5YuqQNzmKx
	zQEcv0dK/h1EWgv9NiDSe/E+P3V30VQIwCZCzvfs7I9tMQoMsGyb9zmGOB8l3Z3FVlpqn9XHMMdSB
	5zzIAhPtlkgu402yfb4CW69li59/I3loj44jo0t4iVmsScEUE2J/zZ60mR+qnslLKPHVon7EtUZvm
	EAz/ArTPw1KQyk4Y8dud1PnvqHYGnJzR4QBzVLmKMvi8Hx5bb5bk0uBE03VYcFkf9YJCT0wKundRY
	xMQ+Mwdko/VYooDAc/rtQphKUBmRBkNqpt6bzSd/LJ2gJIWEnmJ6+mU06XE6+KdY7QgomchnPDwPS
	krbDNI6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVfh-00000003tZy-3Ji3;
	Tue, 29 Dec 2026 11:47:17 +0000
Received: from mail-wr1-f50.google.com ([209.85.221.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVfU-00000003tQO-3fJA
	for linux-amlogic@lists.infradead.org;
	Tue, 29 Dec 2026 11:47:06 +0000
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f1540b4945so1832341f8f.1
        for <linux-amlogic@lists.infradead.org>; Tue, 29 Dec 2026 03:47:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544822; x=1799149622; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PpMXwDKWN2baQm81m/Rra8Zwp4xAXRJoGbFYzEow2xg=;
        b=aS4RKumBz0BXiPEEeqSeYVPw1R0mDTe7Htgv394jZHninVDqEcnRFK4bTn8HpbwUIs
         371a0g7p3D+r6UuZPzWq/MQvlhsa1aHtyM5yPyDy2bbIdqje+uh/KvtbtScVAtLu+A3l
         +B8N7A0HZiDhvZiJJNSQDjTZc6PoTpFlJEpgYxqMAnaBC28arNAerKMx566YT9aMqMXQ
         5gWXv1ZyzyUg7LUpQUwH6lA0sGP3lLUZMk6UBHZF8Ln3vWUeC/8yrp/LnCemeWjIqwMG
         nDcdWtvskb70kZJtFqc9XQbn9lxN/yklJ8L4QwTr1IzmLTDlRO2gq3tpDDPrsHuBGpJq
         u4VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544822; x=1799149622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PpMXwDKWN2baQm81m/Rra8Zwp4xAXRJoGbFYzEow2xg=;
        b=Bu2S7y0mq7CKL2tvTjinCMYOy/wH5gUIDXXEYOZz8TU3wD+gTNnDYcUAdW0cBHkH8K
         SnxJByV9b3n5f2n/TS3VOcjAaDLBVmHUNsjxixw5roq41AJ9iWvO+LGDYtch+DvjeZgU
         X2SJFQ1Bb/jQks594vrlZ807zdw66QzHxuST8P1h/dIzEwtoIUgaee4SKvAU9I0O/cNf
         AJlqi9plFHKGXrnID/MJH5NKZTBjvLcjqpkT591CpEOasFL3taH3j7ElBOlnOQfZ71Ff
         MZ1QGX/ZisTqtVZhZTmCMJAv8E24g9Zz4nNFc9dbi3Ll6XcuJ6C6aOpQ189CDU6x77Ee
         7IJA==
X-Forwarded-Encrypted: i=1; AL+hErE4vsidl+kT/EU10Vo56FElmA3dfzo1TMKON4O1uYLqYsJHg3/u7x6/b1Sk7yRgoWacXHZvVu+tKIZEsbZv@lists.infradead.org
X-Gm-Message-State: AB4q+uHn6EoL9YPzpBF+timUCRa4mLgPxfWrm8OERsKd+p1sOlM0k62i
	n4yNl8Aci1P0OlYJlKknObJGpLMTOByly6BdMbEdma6R8dk/vfzki5x8JxvX3qJj0XG/tPWo0oe
	/dHC58D0=
X-Gm-Gg: AZFdTZd6ler/dtUin10YIGJUS9PnDhZ10+KQ9CNoVIQiZhrt0AQff5isuUOXZ9G/tDm
	JjuUfsUVSQDyJqJA8zitbLsj8zocKaJ7ZnmMJURU31ng7Eq59rcG2nvyuKGlzfRdtvFVa9zP/5s
	oD9pMYQQr6ezNURkpeXX1cwnWbuwAy3B3zypU+0/RNEm8jtGXe/81fmycu16TMzgxe8zSmvD3tz
	nvnX67S+HJcxtY4X1VHL9rCd9yrYkB44prkxlnR6mkR4DL7bRJ3K614iu8JmasazgUi+cF4T7hS
	q3p/JSSKt6vlkbEMTUPxMw2yj+AEBj3OrdVsE4t3+bUfcm9BysCrGmiJxwiG9PJs+V9U1I1uY+q
	5R8LNxRhik0bs93E2/BMdDpbGJiwu4LIZ5HodoU7GXWgMAeZSzeYRfi+NS1QJnaF2il/T/UaExd
	gg7Z/RIZtIFZ9rxPVFT6pOZB+bYnhNfIVwhP+/rSLiFSWEsT0rwMpwpV3sJ5ZgxsRLTxcn/BIdF
	64DRBk+Ugg4X4XE6KnEHmMhGjgATHedGJ56AtGNjM2PbU9VN+tKr38wpJbpxgCSvZidMU0W6FMj
	flC/KH3S/QEMSSHzavsEvipQdEuuDY8jtmVzBfyY+DejKX/eLrkZOJn+RnJEKEogHBgIaz8yoab
	Xet2rkk0JdOg1KC0teh1nO+CPkpBjyphRpshjEe0lwx3XC0dnlUWAsDQXnA==
X-Received: by 2002:a05:6000:2c04:b0:4ef:f799:cea2 with SMTP id ffacd0b85a97d-4f00e1e5afcmr34497004f8f.46.1798544822586;
        Tue, 29 Dec 2026 03:47:02 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52680858f8f.54.2026.12.29.03.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:47:02 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:46:51 +0100
Subject: [PATCH 3/4] ASoC: dt-bindings: amlogic,axg-spdifout: Add S7 SPDIF
 output
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261229-upstream-s7-audio-asoc-v1-3-b92dba53f52e@baylibre.com>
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
X-CRM114-CacheID: sfid-20261229_034704_932950_481C78F9 
X-CRM114-Status: GOOD (  10.80  )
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

The S7 SPDIF output enables its channels in a different field than the
AXG one. With the AXG settings it outputs silence, so it can't use the
AXG compatible, not even as a fallback.

Add a compatible for it. Like on G12A and SM1, it takes a reset.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml b/Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml
index 15be8dae9398..5be598260ecc 100644
--- a/Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml
+++ b/Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml
@@ -12,7 +12,9 @@ maintainers:
 properties:
   compatible:
     oneOf:
-      - const: amlogic,axg-spdifout
+      - enum:
+          - amlogic,axg-spdifout
+          - amlogic,s7-spdifout
       - items:
           - enum:
               - amlogic,g12a-spdifout
@@ -54,6 +56,7 @@ allOf:
           contains:
             enum:
               - amlogic,g12a-spdifout
+              - amlogic,s7-spdifout
               - amlogic,sm1-spdifout
     then:
       required:

-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
