Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BF4606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 09:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JNfMXjup;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0+j4aG2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q3Zm3Q831XH7hJ9fokw70LzqLaTrzUWqhZSymqnNaqY=; b=JNfMXjup/FrkZzXReVYjOA73rI
	1AFT2V51eZ53sp3/ggCrPdVAycdjWmRJ/snntdTReaoIcRRjn4Kh4jFb9ADYuHdDydfPPX2PV5CFq
	l1dVSrZFWc6qUIvM5U5euj6eN6YBDLcAzA4RExu2UpcHL/pPZLFImJS5p6N/ObBauWOBPiRJsTkF7
	VAgwogP5S89dlkAD1p+2bjh6o2Sh2LTyfijnA9KpctgnttsFH0TfeXVBulakbevhq2Fte9UNriW5l
	sySZcdgIxdNw0M7jJUOiXr6UQtM+M65REiykpwMf+UR/EDexWleyiW0B9Uvy+FHOHxDS6YW7aVxLj
	R+SKhMWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdldV-0000000DCFD-3vRI;
	Wed, 16 Dec 2026 09:49:25 +0000
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdldS-0000000DCDw-3i8e
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 09:49:24 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8b271e573adso958175b3a.2
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 01:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414562; x=1798019362; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZRxb3DbT844KEZXZWDR0jkpdTcWPLYAkotDe9Cs7i7M=;
        b=O0+j4aG2MvgjgSJqenopzefXNFO2mI7okiL1lNjdeR2IIN1sVumuRTXlPaBKfxiqCD
         94mwJIZ6e1Siia86IZA4sZnEPGAgzh92/8w7LSyxsOL0c+zgtdMGnq7l1j3yM/sQ+Yeu
         RngQz4B2EZsH4f8ml5oaAHV2yrENS4kXWoaghaIspBkZ8ITghsJ1jnkSfNHU7J+C+t++
         XtjiLqE8cC9pGnS6ClzJhYIEQXw431r3/gC1Bsi6JkKXYin82T+aLRKmW8qJAl4+NndD
         QfORucbS7RcXhnF7kLDv3aYccPM+pJzxV7a8/sSnpArwJvoSvcu65L8RCm6LZBsA7vSC
         MSNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414562; x=1798019362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZRxb3DbT844KEZXZWDR0jkpdTcWPLYAkotDe9Cs7i7M=;
        b=cLxU+7mgHaU+kwavS7Ij3Fc1jSLpw8lNO2nvZoa2Vzv93ImMjhogujzfOfLeoy+Yui
         Fh5E9Jf/kZAPGbfJlrvjIiQHQnqP4jrCqdkVdWOHIEuH9NLuNvEvTSW/PTS8NC8ClEt/
         GvkEQS3Auk3a3H5Camwblbpwr+3PVDQUd76AoQT+Uot6LwRoCr0ZN2MeUVVnXIu+UNCN
         9wgVyhOI1TcKBUL8+R45VNW49ki4DXixOc/DhBF1o1f3/RB6QZ4sg8rCSLocvrZNO5An
         cxLBizM0Paj9RZjT736cw4GMzhI24v5oinnAuu5IXiOUjMGbQyZtP/Fl8o9DWs5FE8dj
         g1sQ==
X-Forwarded-Encrypted: i=1; AL+hErFZIYKWv7HzEEfzSYNh5vXce0VHK6s8McZBoHjMNpiasc0enuAcltdFXJhLF6W768hR6F30C+bmOroTcvfk@lists.infradead.org
X-Gm-Message-State: AB4q+uHgBYGRW85As+z44BKJE+vYWhm6EmuSSZMRmbDoUkwhK4cS1OqR
	+G6/EAEXemPA5N55NXQmlYnvuowuvYSufF1wUZN4nhDhbLFoRNaRR/j5
X-Gm-Gg: AZFdTZdS5INbQtFlu5v5IINKTQ+qkSWpbXSlTOoe3Efw6b9+UxeB6QACL3tDm17KYia
	N8AJX8aLGCLJOj8Q21epqR9Z4R8tb0CqArBAWEnC31RHaDynlvRVeMqROQGQEsRxzpdjZntjMSE
	ZD14V3TNOQmSSzxzdI/WiebcibxEIa0CBkOy7o2QxnkAGPTHNeo6S5GmSwlcilOF8hSBgzDsXEr
	U4CntMWQlu8tH1fpoBOyHnXnYKW6IAZUO5yTrS8GISsrMc65/pmFjSIzIBFdFEojT06FQ3Bzf8j
	Zt0/h1/TENn3dY+HmdAse0Iuz4BC9PX0dDVmJQ6YXdb66ptV1UdiDMrPZ/mSaJD1GEmRdrGAR1W
	/318kVh7e40P4N24bEvvGnyRivhikP19rIKHzA1MNbdoABSNpFmpmMBEZRE5VZR58lWk80AMyp8
	O70LRF0kGBAH+jaG9EALKALaZ9GG4pqVJE9pfWCOkEhgquVw5QrsVIc89Ms6Pu1Nqm3Gj4EwipH
	6R6wdPHPxcjn7h2Tt3YYe26Uk/dL1Gx9pM3XINuXQj4d/3OlHdM0KMHbwFk4EHIi6FnsAv4cWLM
	REMaiAs/a+51UCjL5t0/kfvqcxIId90gRsl/ol0BjMSbbVvU4z+Dg8wgppLkEM5Tb0zbEH8pTSb
	scOg3TAY=
X-Received: by 2002:a05:6a00:4289:b0:898:3898:3826 with SMTP id d2e1a72fcca58-8f0a20af255mr1557770b3a.14.1797414561952;
        Wed, 16 Dec 2026 01:49:21 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970567fsm4525768b3a.12.2026.12.16.01.49.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:49:21 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: ShanShanZhang <shanshanzhang711@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded handler
Date: Wed, 16 Dec 2026 17:49:07 +0800
Message-ID: <20261216094907.149179-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com> <20261209081634.ZQ9pFasM@linutronix.de> <20261209161130.Qz2Vnt0p@linutronix.de> <20261210070207.367475-1-shanshanzhang711@gmail.com> <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_014922_992644_502DBCB9 
X-CRM114-Status: UNSURE (   5.03  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Martin,

As promised, v3 drops .use_raw_spinlock: with the NULL primary handler
all regmap accesses run in the threaded handler, so the generic
sleeping regmap lock is safe.

  https://lore.kernel.org/all/20261216094840.149097-1-shanshanzhang711@gmail.com/

Thanks for catching the wording.

Best regards,
ShanShanZhang

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
