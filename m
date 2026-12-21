Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57018606A31A
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 16:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wbS6Mxy+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fEpCh+n0HZN1Yr68CvFSQX2PnkcIFbtqUvvPHs2UCSI=; b=wbS6Mxy+qHv8JgZwYBhBG8id6l
	crdhgkbet5oBY2j6TneD6pNHmp0MPjbl+eIvaBppUnlsxdwLIOxhdnNt3GxNyGrF8nXIzmrb3Cnay
	tKhUvGXnNv6VfwlfU6fPWJ/b8L8pyWGgDSU7/1HjG3Zz4uJsle5yBdYmdv2pGSrSHAGcJexXJLlp7
	9wdm6VmRoDPtJH1S02MhTlJsCathWgY7NxKmTPsTinOcRIt2eB8p+DpZyO3BZaNwDFOAUTWjWmv76
	sHxCoxoqWSB3TYBBntRL2PshP9IT4c2Ab/RvFcFsOQ7GAluVYVyxGtiBX0jaVs2ifhfvQhgvW6fjD
	CLXdvl+Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgU6-00000008aKD-24fu;
	Mon, 21 Dec 2026 16:43:38 +0000
Received: from mail-wm1-f43.google.com ([209.85.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfgU4-00000008aJI-0qw6
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 16:43:37 +0000
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso11928565e9.1
        for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 08:43:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871414; x=1798476214;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Da6w58gg3yyQ0Pq0WUyPqWhVrbCbyDmCgeqs2+SpHTE=;
        b=zWVjC5iBywLRmvYSG2sH3wIDs3nzSAFfmrB5BrDHxJbCV/0Z9Ih17RA4JV7CfwZAgD
         tErt9VbiQ/bxC0NpVx0keb2LzfX7egRagfsOZEqtu9A1BQFfHY8TZCYbT05XogayN5+c
         EghZ+92cMDg++rWxui91RKEmj+3Cxj7i+45joMiCnu18jC1vD6f/DavfwfBLVvMf79+T
         gprUMe0hmbZZRSxtRfYUM6d/w/Wgum5C7Z7f9yOP0UhxDRPyMayH5jVl2ymTDqRQHoiW
         AhZj0N2GR8e4kLb566b8OpviZtQPEZzbxnae+84xBTUCS3pLtg9LCp6zgAiH+LDHMiml
         aDyg==
X-Forwarded-Encrypted: i=1; AL+hErHqMrUDDZ2xWpBD3gML2TrQsikG52W0mvs/9552JxP8pn8vNPAm2OBaYQKvslmeWoHxzEhOkIzbYvdFfNfX@lists.infradead.org
X-Gm-Message-State: AB4q+uGnStGiecna5aWmcWnKDil6LkR1JhaNKVnfCmTEUltLLOKAp/5A
	9sR7ftdrwwdR69kYuYoBBz18IGQ5vco3RKVwy3D6Mi5m8d+4piWbd5Mk
X-Gm-Gg: AZFdTZcCqsb0bO6oP8otB05Dd8K/wWqPsaCcR8veuBgdi++yBC3mLQPh01Ly5pTCBp3
	EvRYQbMGVSysE6zmwy2kR559umOpBZIi7Z9M0t+l88CmwlCOfJN1p12IoGzSvKQDnEX5DRf8DFk
	O1QnTvPZeF7gPjUarfBFL+jwlfNSP5sjZDjhy6qA4/HM0QAp1uP9+Qz09HRUB9H3x1o1xh9EfOA
	bOkfsHU5gLYYlciOmAH6mjENNymeLSvnEX44URpxtdIuB92yb3zUilyNqcJd+gPOKFUrt5K46kh
	huH5lnf9wbfa09/ZGY6MN0Wcyjbkhyyu7JO4WErNLvIU9YH6JFXAHUXXP5rL3plEDRWRSWOcTXW
	TN4gU+f+MkasP/y6YtF9CajwsFpVXr/GOWllf1AtYWGcXfLi3RIUlmTp9p1C6J3YHLdCGVjZIFq
	z5ZwP5VdtmslhqxAqIOE5xUkFA7Fil2JXk0MHTrD8aQRl6ozon7L1dWilhroV26P84Aq5uQqV09
	9Qw06Gb5+DtCh1fzSfM8A3TLvGm5VVdkjw7pfOOloAE9AzCNnomFFqy4uRIwUMnShY3uCA7kFiQ
	FPZqy7O8UNjpF1xZRpBLU/UW8DV8FQme9ULdOIqIzS8jAB3bGb8oTeRJC7UPYmm6ISHBJESTiAs
	FL4FrjZINC7fKBUsatUOsjzTzIt4eOL/dChzv4y4LLWmbzQ==
X-Received: by 2002:a05:600d:13:b0:4bd:ca55:7187 with SMTP id 5b1f17b1804b1-4bdca557379mr33516425e9.5.1797871413922;
        Mon, 21 Dec 2026 08:43:33 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm268177705e9.2.2026.12.21.08.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:43:33 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Jerome Brunet <jbrunet@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: Re: [PATCH 0/5] mmc: meson-gx: HS400 on the T7
Date: Mon, 21 Dec 2026 16:43:30 +0000
Message-ID: <20261221164330.335061-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1jik0n3j4o.fsf@starbuckisacylon.baylibre.com>
References: <20261215224031.292008-1-tanure@linux.com> <1jik0n3j4o.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_084336_259505_A186984C 
X-CRM114-Status: GOOD (  22.91  )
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jerome,

On 20/12/26 18:24, Jerome Brunet wrote:
> A setting as close to the edge as what you propose here can cause
> occasional write or command errors in the field.

You are right, it is too close to the edge. On the T7 it is the upper
edge, and the default phases do not work there at all.

Ulf, Neil, please do not apply patches 2 to 5. Patch 5 enables HS400 in
the VIM4 DT, so it must wait for a driver that writes correctly on the
T7. Patch 1 does not depend on the rest and is still good to apply.

> Can you try the default phases at divider 2, without the
> tx_delay override, on the VIM4? A sweep of tx_delay against core phase
> would also tell us a lot. The sweep must separate data-write failures
> from CMD-response failures, because tx_delay moves both.

Setup: one Khadas VIM4, HS400 at 200 MHz (800 MHz / 2), tx phase 0. At
each point I first look for a CMD input delay where CMD13 works. Then I
send up to 64 single block writes (CMD24, no retry) to the boot1
partition, and read every block back at the driver settings.

One column is 2 steps of tx_delay, from 0 to 62:

  core   0   DDDXXXXXXXDDDDDDDDDDDDDMMDDDDDDD
  core  90   DDDDDDDDDDDDMMMDDDDDDDDDDDDDDDDD
  core 180   DDDDDDDDDDDDMMMDDDDDDDDDDDDDDDDD
  core 270   DDDXXXXXXXDDDDDDDDDDDDDMMDDDDDDD

  X  all writes are good
  D  CMD13 is good, but some or all data writes fail with a CRC error,
     and the readback shows wrong data in those blocks
  M  CMD13 fails or is not stable at any CMD input delay

So with the default phases (core 180, tx_delay 0), CMD13 works but every
data write fails. No tx_delay fixes it.

With core 0, I also ran 4 MiB writes with random data and compared them.
tx_delay 6, 8, 12, 16 and 17 had no error. 18 fails sometimes, 5 most of
the time, 3, 4 and 19 always. The middle is about 12, not 16.

The CMD failures move by about 21 steps between core 0 and core 180. If
that is 1.25 ns, one step is about 60 ps on this board.

> It would be great if you could test it on the VIM4.

I took meson-gx-mmc.c from your branch (c041b02d49a9) and used it on
next-20261215 with my other T7 patches:

 - eMMC: HS400 comes up with core 180 and tx_delay 0, but writes fail. A
   64 KiB write of random data gives an I/O error. On the same boot,
   writes work after I change the clock register to core 0 and tx_delay
   12 or 16.
 - SD card, SDR104: reads work, but writes fail, so the root file system
   does not mount. The same card works in SDR104 with the current driver.
 - SD card, high speed at 50 MHz (no sd-uhs-* in the DT): it boots, but I
   got 6 read I/O errors in one boot. I did not test the current driver
   at this speed, so I cannot compare.

So the T7 does not seem to place the data launch like the G12B does. I
do not know why. This is only one board, one eMMC and one SD card.

I will wait for your series before I send a v2 of patches 2 to 5. If you
prefer, I can send one with core 0 and tx_delay 12. I can also run the
same sweep at other dividers, or test a new version of your branch.
Which one helps you more?

Thanks,
Lucas

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
