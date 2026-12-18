Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5EE60A2601
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 01:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b0fXW1Sy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WbdFHOZc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FT/ZC1ddnEoFDQS4R7VhWtOUMHLYUm6g7Vg4/3YpITk=; b=b0fXW1Sy+cCSTou37FBU79zf6o
	ZzbDlCX3zgg4aTsl1sR5wqQmvFsjLCq/GN2z8SydmZweCVOsFGOBM9wRhOPo3r/hFVDIqnqp+W0xh
	4O8Owol256sHLjENq5mKgTwTSaRDNhnptooaai+A99KReLLdeO0bc3I4B42JAl1Sdc8X9OJEShkxU
	9k5SBk14rqOOHa8NvjPIAN2XrOZv7/FvXi/U0tWVcRkBBJLEKijAOuB57+tkgFUjWEJ5Hhv0aSKxV
	Qk1uIxPHFQ2EdiDeR7lP2utfX4ND3/sfucI63VyzwiwYcRX7+gSraDr29vj5SmNMiKTYWQdV59+DZ
	8LY5EhCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNEr-00000000zJz-3o9b;
	Fri, 18 Dec 2026 01:58:29 +0000
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeNEp-00000000zIj-0gcN
	for linux-amlogic@lists.infradead.org;
	Fri, 18 Dec 2026 01:58:28 +0000
Received: by mail-qk1-x72b.google.com with SMTP id af79cd13be357-94c95320a9fso166462485a.3
        for <linux-amlogic@lists.infradead.org>; Thu, 17 Dec 2026 17:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797559106; x=1798163906; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZwENhe0YUh6yV4A0itN5CEvaXZ4Qcw6mCtbIDYAt6s=;
        b=WbdFHOZcfWTMQOCe+oIl4zhs5Amj+inmVPOXZ+6M2UzQizGxTAeF2mrmQ6tjKIbToJ
         v+AnDkLe4S7AZDred149/FJrWmibbs4nYY/nQ7OTY5oTxsBc6qZHkEZl2PNJj8HMnYDP
         BqbEhZtt4Z+z7GvvWNnpN3vTlahAa3oaIVB+VCVT7nFn6QX8W1D2d0Gn680XTiKi6KO7
         9Y3M14FpEbbbzCB5oI/Q3z3MMfQAOt+obQ4bK6823u7Mg8kUmQOfKTkL31AbDnsQ3vJ6
         wASrl6t4mcB7be1CXelOUMc8FAeaQBJgcqXwdb9daIjDD9IQQVjlb5CLJRueN+jBRKge
         JZ1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559106; x=1798163906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YZwENhe0YUh6yV4A0itN5CEvaXZ4Qcw6mCtbIDYAt6s=;
        b=h/yQScI9uYzuaMDo/6t7PCJlKn5zd1mlEH63g0+D3Tcmm01Bk9luznC73KCgsXNK9z
         F2kkI5wiBhg33KshxyLiBggVQnY5HjZwtKAs9ig61hjBpSgamPx3hSk2FOOltRdudGId
         ga/8LfaobeS7vPU8o+j5mtVZwYEF1Yj3ek/4g1ylx5SMLnuZTM5WSMwyK8ij8eX10MQr
         +NbYofRS9CxdH9zaix7MPmbhN/RrN9fqi8P+g+EdPDIt69feyQ5BQ5bkru0bYn2NpoyA
         3v1GXavOHIVwrve3iR8q3M32pVgMbLCOCmfV4jXL7aO3rWYN7WEiLw2K9lrplnBufbXI
         5MTA==
X-Forwarded-Encrypted: i=1; AL+hErG/K2PIXplu6waP52tRTaaCcEaECD49zQnniwB4gkAtbyC8Aj9yoyKOvZhoa6pKlxetJAZTsMG9Dgk2+cE+@lists.infradead.org
X-Gm-Message-State: AB4q+uG4tpPG9XDSsEhElRU54mqp1d0FdWHE3JjCH7R0TEonFPtATEnR
	mataL0E1jnXDBpp116Gf3DGxXT0/0jBdCfqvh7HE5QzgLZsu78IMEHab
X-Gm-Gg: AZFdTZdrtPhBlzgAmwD2xkoFK/bqY0bhUELugqbtdHLvZxYK99EF1pkoPDH8xhhLOrz
	4vvPUx1OijGLwPmkQ1b4RPAQSPHMI3+RyMZtYflzG9ej/xy3/QS/WZFUi2I+PjJDF0wM0MXdlC0
	wJuOwPTESTj0bgFIRzlZA4TPmT2Jy61I3S/uYnQkgLpPWl2xO0Q/p6REBlUIrtkfrN3plI8tp2D
	RZP6v7rNmhx3bzblQsHYbnpFZDDrnwdC5iY6yQqGMsM63XOa+FOn0CP81UmcZvP2FtbOfzBwA0G
	TpB77ubLtYfXRiJN4ZmBeYE66Tw+CT5H7s3sHAV153gwy0syGExw6hueexWOpi3zofC5ufg6RTU
	4bKH64+eQDjdTtf7JlgfoWNshx4eVgrO0HP14j39ZQFlozKpbfT2M4ZSfo3SIlZrmAJdwKTCqXZ
	b4LHwQEfXIhbKp8NjTeU2G0jLrYS4RkZWg971IKtqcsM85aHucFAjc4SL5WVjPPChvw020n3YrX
	RUeoUgz6N4DORtRk+TypfMuqSCKAYZ0Z8zhUlefThz50Gp0QlJZacw0kVqHQb/ew16IT7VQsQ0T
	BpmKIFHka3NesLUQRDY0PI5T7ZaOW7JYB2UJ4q7ZzRs3c4Ci2eGFoYez2tkj
X-Received: by 2002:a05:620a:28ce:b0:93c:7040:bf7b with SMTP id af79cd13be357-94f0f3280f8mr729531985a.9.1797559105571;
        Thu, 17 Dec 2026 17:58:25 -0800 (PST)
Received: from shan-YTG-XXX.. ([191.40.27.22])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e64f7bfsm555271985a.23.2026.12.17.17.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:58:25 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: bigeasy@linutronix.de
Cc: ulfh@kernel.org,
	neil.armstrong@linaro.org,
	khilman@baylibre.com,
	martin.blumenstingl@googlemail.com,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	jbrunet@baylibre.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdio: Use raw locking for IRQ context
Date: Fri, 18 Dec 2026 09:58:17 +0800
Message-ID: <20261218015817.473074-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261216095906.F5Gj0r-y@linutronix.de>
References: <20261212055706.33695-1-shanshanzhang711@gmail.com> <CAFBinCAO+3t2DkNV8qXNybfcG-uQarLW=y32e_+a2jmg0AKCFw@mail.gmail.com> <20261213123222.218791-1-shanshanzhang711@gmail.com> <20261216095906.F5Gj0r-y@linutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_175827_206264_0D9E3675 
X-CRM114-Status: UNSURE (   7.88  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

> Would you mind merging the two irq handler as previously?

Yes, I've merged them locally and dropped both raw lock changes.

While doing that, I noticed a possible race in the existing driver.
The IRQ thread saves host->cmd before calling timer_delete_sync().
If the timeout callback is already running, it can complete the
request while the IRQ thread waits. The thread then goes on to use
the saved cmd pointer.

I changed both paths to take and clear host->cmd under irq_lock.
Only the one that gets the command handles it. I also arm the timer
before releasing irq_lock so a fast completion can't cancel the
timer before it's armed.

I'm planning to send the timeout fix first and the IRQ handler
merge as a second patch. Does that split make sense to you?

Thanks,
ShanShanZhang

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
