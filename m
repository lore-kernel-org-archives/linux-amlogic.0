Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8C3606A31D
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 11:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tzUG+hwe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FDY40ojI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1yCTKMbuKxa8mEBkvGP7mVkdwDkmx7OABhcdk3L1Lr4=; b=tzUG+hwe6uYgjFPCPsgoN02veA
	WyK+k4yE0MJ11ioOifS5RJKTIBjMTuDFo2S+AK3HxO8oML59XGJ3MiFSl75R2Tkfaky1bGAHUWFVf
	ynzZW74cBCsiiDA059cfwLXgDlVBr8SEc+qeJJzhfstV3hnUUMvHT32RoLxzRklngDW0zfnLyjjtw
	7idYYAIpl3ugmRk2xOppA2fnxsqWOc9j9eh9rIxVHRmLZWszIOxYVp3REdt9OIyh2zfyAigMGpdgR
	mGDusy2XXfZ9WPQaXRLZyWXlPv19+s/+Q3adeA5wp9CTpcwCd09JjAEvWddcGrttsN25mBPu+yFTV
	X4TQ5Zdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchZ5-00000004for-1it4;
	Sun, 13 Dec 2026 11:16:27 +0000
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchZ1-00000004foD-3HIY
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 11:16:25 +0000
Received: by mail-pl1-x634.google.com with SMTP id d9443c01a7336-2f06ff94acfso11609415ad.0
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 03:16:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797160583; x=1797765383; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GYxmjV+myIBcPGswCOIzpRMaTCtdL8Ihijwnth6WCHU=;
        b=FDY40ojIPB9ld5E+UC9co9EBfNJrBrlRat5f5ilCCG1FBrFpMQNL8VOGa4bzU4BfFO
         lr86TDoDl3hn4MSF8Lq/j7dqehaHoGljtZLhg/qIc/W1OVl+FoizC2WXliGkyP+9kV3X
         zQbdvGqstvlXr/p4G8WlW3fgrZVz1zHb4YhiDoNiEHhNcSXHR/Ai+Stim8k3CVbh/HyM
         DxVaxnF6RL11CqYFrICXOcA3Y9yySK248nKArmt+pemSYpVlt52E3lM0ZU8fLZcwtU58
         XbgcIlxPZmv/vVs9UnDX05EoouaM7vIJeKl5cIbF+uz5OaIExCw0ngT5ZiXnHNaYhIiI
         18RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797160583; x=1797765383;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GYxmjV+myIBcPGswCOIzpRMaTCtdL8Ihijwnth6WCHU=;
        b=ESc2jolZpcRdhmOTu/MqqbhHJm0O7n2fcc6loVx4RpeT5CCwzAb1gPEqMz7Psvcf9G
         O9E33WnskFXv1QvGNOkOf+0NX12aCwir7y5YrLt/GfXzj/R8clq5N7FJE/0yRT0ZkoVG
         lKcMzNUWD2+/ffE8EgIk8zpG3Xgyxt3GeLK0cCtFSUHvO+UipJ9C5NphLME6wwXK6ZRA
         AU4jHkYLmi68Ei/s5x49reHL3XuuELpqn9s49iJDslpD/b0MtpZ9vqQqbFWPPxHc2U4t
         /tMUQlxVT1PIhohhs2SJ/KjpaEnXtGw+WRtoEM9DOh+F0XsHBYZIR2Vi0UHM8YdvvdTn
         Z2Dw==
X-Forwarded-Encrypted: i=1; AL+hErGAJpLsp1TDv7aDpGjvEOjKEMs/hjBpOsNNA+devnqpNypb0jFC/FUXGBKZh4ZuXtN/ji6Xy+xFM5GgMeEE@lists.infradead.org
X-Gm-Message-State: AB4q+uFJkZZh2rAcf9GBfPKGQGavYaYoOVtmnfSiTLayFbYnDWxP6vQr
	6jbbk4VpAT9/Jc9h0XNEU3m0wsJA6fXr/P7tumWKM+Y6cR7bcOQQDXxl
X-Gm-Gg: AZFdTZf+/kQ1CUHq8Bdr6g3pthLL41XdlDvwIlu8uuow5F5IC7DG9VW0lJzYxGLIjrI
	9kWpCRjmVZPic441vXjiDSHVDo+r/i55QKOS6WDRMO3jR80Ob65lAeoXRwvy7z/W3rjXsMbjXfO
	lJOvb1soRjplgU4wzTDXuhc3oZ8IOz0cJvS0cvesV145dWQpDLxlcKWtj+imr/Fh1HmNclpDrCn
	TRB4M6hfdxIX1NZzTE3dXeWK7UVYovf4KzGSB03Q2w9fDXtbdCdkf7j38L6rgGBuhHsq6YMLzg2
	b0w0PwXQJVpknTGfT3QNR+u+yu0yfGRyogpO2x0nbO20c6H2NUmN0Oq/ZhWWAOKUiCjexv99blh
	UToWikfKqQKdW8GWOKyX12brlAhSljrIlgzGdfTsRo87ec0U8WhrgC33cS1Piq9fCuLw1DLRSkN
	OXgyOZSyXdrvpcYlm/pu8qEFBxbNNUs9pVt0DuEIXNeIr5rp7wn+z4w4Umpod/t7Q4mV7+LnJ7l
	RSvDQy8FWe0mmQ6u2HcjffELuXSsI0WD+cpk2QTuXl+G4zIfM4eInplU4DwUrVuae9E3s+2LVI/
	mp3ZCFLbtvDWGiZlO6dgq505OY84NZfOcuit7d60Y0Zkx0jP1NIyVZlaCPhCFtFXt/O9VgezcUD
	7ykKL6sgMrhE6NYE3Ce5K5VvJ5A94OA==
X-Received: by 2002:a17:90b:3911:b0:3b3:a74d:f848 with SMTP id 98e67ed59e1d1-3b8e05e0b4amr2824143a91.15.1797160582910;
        Sun, 13 Dec 2026 03:16:22 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-52-220-120-208.ap-southeast-1.compute.amazonaws.com. [52.220.120.208])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b910d6c7sm6276143a91.0.2026.12.13.03.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:16:22 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Xin Yin <yinxin_1989@aliyun.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: Re: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded handler
Date: Sun, 13 Dec 2026 19:16:11 +0800
Message-ID: <20261213111611.209378-1-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
References: <20261209034654.237594-1-shanshanzhang711@gmail.com> <20261209081634.ZQ9pFasM@linutronix.de> <20261209161130.Qz2Vnt0p@linutronix.de> <20261210070207.367475-1-shanshanzhang711@gmail.com> <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_031623_850617_92E4ACB6 
X-CRM114-Status: UNSURE (   7.66  )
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

Sorry, you are right.  The wording was misleading: .use_raw_spinlock was
not present before this series, so v2 added it rather than kept it.

Sebastian had noted while reviewing the split-handler version that this
could be merged into the threaded handler and that "having the use_raw
thingy" was "not hurtful".  That is why v2 retained the raw regmap lock
while making the IRQ-model change.

With a NULL primary handler, however, all IRQ handling now runs in the
threaded handler and may sleep.  As you said, the raw regmap lock has no
remaining value here.  I will drop .use_raw_spinlock in v3 and update the
commit message and changelog accordingly.

Thanks for catching this.

Best regards,
ShanShanZhang

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
