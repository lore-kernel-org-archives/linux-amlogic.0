Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B906A60DAA3E
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 17:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cgTmiCSP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AJTtEvg/KMNBa87aydA9owyV8cQuYUrTZeMtGHUaUt4=; b=cgTmiCSPoiAGisyeXo/BGWf7ZF
	E4Am74I0qOHrwpxA7HLSXUrObCsURwoRHop4sc9LghezXsSVudgPYM2hziVZGZHcUlJiwgAPnWwVI
	jIIf6KhjUb7Vr6FGjnRODJ3TbyTzZOm4zB3uzKt9u6tNPLDie3g7I9jIU2W6JIWbRYH8xqrUAhoUF
	1kgZkqY3E9P6yev9WZUWd2GIprwC4XyjqMvkK7GIbdk+TCupQm2xPk0fLJaLoRwAn8vwkJgnTXmc0
	Cx4Be2egc+4JjfLYodal5jcbtwzWyxg+/N524U3u5UPQjgzjnpweukDvyhZnV/KqgKu+y4/E7wKZ/
	B+t1sBNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWs-00000008qi4-1RmG;
	Mon, 21 Dec 2026 17:50:34 +0000
Received: from mail-wr1-f48.google.com ([209.85.221.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhWP-00000008qJB-1pUo
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 17:50:08 +0000
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so522797f8f.2
        for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 09:50:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875403; x=1798480203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d7LTD2zzCX//HJF6ZwwkrYDl9u8yPNCFY3bTxnq2B2w=;
        b=CUFCav78h9ozNbYfrRqn5/qKD2p0RpIPdVPN42qwInSVgWyy5Cnk/4VQ2LHE0GGPXq
         2RuPULJIjO0ZqP8XD4bQn1B+yQwBTff/sidYlgMzoXP0JtxDvcjr7Zxx56WVzDSlnRlI
         XO31KzIEPdbEKfnCXPRhV8EoUAG1qm1GHsWIOv7A/LBFz5XSHmWDTdU2k5+aymz4ybZx
         2E3nrgvs4NT5aW/OywdmZpErCEDak6XHFCJxI6rYPqR1QdzPfH0QrmCo5+yi5lnum1rs
         FW8ubccCJ0g9wYhymQwgtG4s7hiOL6/M7j3j0AlRRssoKWUZdfi2ukHZrAXx+Ij6NLw4
         9xFA==
X-Forwarded-Encrypted: i=1; AL+hErGVifz6d7RMikQvLZUTM96y8vYWgH9Wap8a5LkuOB1uK8nA22IqoenZszYnW9Y8uspZPIOmdXrNmWDWTv8s@lists.infradead.org
X-Gm-Message-State: AB4q+uH4ZVgd6nxv18puHBZkjj7eeLDaH7JDU2i38qccxipyLv7RXJa/
	dsaR3KWM7L5sBlo6r7XIFcQfPOG4ouueT9TKJquqRd8HV2ib1wsCZwOr
X-Gm-Gg: AZFdTZc7Bbsw3ib3fCdovUni5eAS0NrrshD5dP7NivW8QU3VUEjhikeKuX7lu48+Jxx
	C5Cf3xvswtz0SQYyK9A5lHmpp989SjL2yokZWKIfeJR/93FNYhuoqGS9EAECoa/v+ERgd+bchOT
	/bvFnLk9jjhVeENrslNhaTxMVNfO0zS1R9eu2MTdTLrENizRFELwOQ4eACYbvEEWYaLvydvAtHC
	07cXyc3ZDTNz9KymyT4+Zg70aH+m8S3OLnXa3vQCwIQXA75NLyJGTzmXdVS2V31qNbRw55RECvP
	dfdxhijlMfj3zr6/vryocC1A9f1Go5vdekiGZjTTZW79lx7Goxq/gdnw1ACLoB63gPjz67KAQei
	Tli6szQ0az50czJSn809oJhgrgXdUZpbKDH2ASg8+yyRugzyir5FYReub/HWNk12SngNQYciiZN
	o6sve+MPhRcsMxC0BIYzba4tUK5TYsvn349/G2u8kk/yxSbm8tdOrvfXx/7Wy2lmlJI3vgNaRtc
	ZreOVZIIbdVRRREEyogXfZaETaAulTXvS4sdvsyKTExI3vvT3oqk6eB0jmb79zYtQ9ZjVgQStba
	ni38rLfvISfdWhg1HZaxGvX6TizJbiY8qeUqRxRm8q8gIkuZ5JA2T6qjWiad8klWl4JY97nCJ5E
	wYXEi+PSNRnIZnEPImww+TvqI2yV3AYafrOodSajITKDuDA==
X-Received: by 2002:adf:e186:0:b0:4e8:c223:fad5 with SMTP id ffacd0b85a97d-4eee36c834cmr13461703f8f.22.1797875403544;
        Mon, 21 Dec 2026 09:50:03 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm13643536f8f.58.2026.12.21.09.50.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:50:03 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	Chuan Liu <chuan.liu@amlogic.com>
Subject: [PATCH v2 3/3] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Mon, 21 Dec 2026 17:49:58 +0000
Message-ID: <20261221174958.478862-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221174958.478862-1-tanure@linux.com>
References: <20261221174958.478862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_095005_491036_C441BB05 
X-CRM114-Status: UNSURE (   8.12  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the Mali GPU and give it its supply.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..7ebd0cbac227 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -337,6 +337,11 @@ khadas_mcu: system-controller@18 {
 	};
 };
 
+&mali {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &nna_thermal {
 	trips {
 		nna_active: nna-active {
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
