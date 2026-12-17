Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F932606A31D
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 11:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LOmgWRP1;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=d3Lkx+qQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5nVxFeqDLfRrYlYlzqRt9zJ2xX/kc4YrjAGEUQynWdg=; b=LOmgWRP14+hwqbyOcKKuhk8opN
	BBY753zLLbsUq2N1SxVhax6E1BxX7NQfsZl19p4X3xqTVN7NMd0MNxzy7t3NTLBSyW/YqlwvVE3YD
	sR/gH5aYozcO9qec0DLawtQzBSU/S5reRews3e5TPq7G5vhSExg3oVfeWzpHo3QOvHg/BG8hMQaHg
	p2TjOcc0sNojXvkgIVx6TJwapFmcPIpkJo3Oq052fhvlubJ/yCSwjhmZ+FQFVV96Y9kgHcwq8IV7p
	iEZW7GOZzgM0dil/qXnwX+L3SOh4zbT3Jp9IjQmKyO3PJtkuGdrw6Z8jVL09thgEUDvorOUYteBDc
	opLAOIEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9eO-0000000GZcA-2aQJ;
	Thu, 17 Dec 2026 11:27:56 +0000
Received: from mail-japaneastazon11023118.outbound.protection.outlook.com ([52.101.127.118] helo=TYDPR03CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9eK-0000000GZbJ-3x6b;
	Thu, 17 Dec 2026 11:27:54 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WT6FHa0Ly4w2FyTVNoTOzIpT596Uovs02QcSLD0HR58QDOyiRAvwF8uqS6qEq6rOiygzKFvisJ7g3VNaB4Opjmo0a0B4jKHgDCpGD3zcTz+SETHzO+6kh4tZ71JNl2c265psO5pYYw3z5yE6IiMlGvpGXoDaefvFTPyWV0ISAbFtxT0OmDYJU6Vmy95tX3ENn9g5nkxsfnpG85T5F1nyNjzHraNiy5pIyu/jPPunf77FD07UMg4Vwu0KosliAfOVMm/tavzSVp8RKmFlIY+Jmz5YPQsb6WPrfrrpfMGUUgup8xF0wAogygdwNqZf9ZsaKLsebiDkzIL6aF9B3cljew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GdSNge0XYE62G2ou4uBWmVkqXwGxkT3BchoORlNUYGA=;
 b=hE2fXSP8FPCj8kHuub5jKiOfUlG+kQKkkICOPV2XuSYxKj+x/GFNkZLd4ztOXL8Qm9gZfuVorPOZWjuMd46EbbTiU9UepHxFDJyhP8Yi8jGfwe9hLFmt/cdCLgjdjVPt1Ld5y9ET1x3Dq6uGp/3x1fOsUPYKyy5JIOEp2au/7QxpcYCte4lVzztM7Zis7nrIQ8RH6wDh5VAgpKOGuWmtc3jteuC087eWqxqVvr5iz6oIpM4cC8u4s5yjB0TD7rSb3QxxbMa4snoxXmTC2xs0Qp8+iT4SlbITmoy7QzD1qXbZmbk/fRR1s5kOxRE7UDhtexJzk0/Z95OErQnSlrOlGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GdSNge0XYE62G2ou4uBWmVkqXwGxkT3BchoORlNUYGA=;
 b=d3Lkx+qQyCnED/0ao0kutzO7g6JFLCN0Xq28j3LlDJSkcjEch/KtTr93mcfbw5J7cTMdNw7K5coKHDFlFmaOiK5eXbdtKuAOblIk3x2Jn9KZOD4KkaPy96FTsK8IsM4BnWZut2zooIseAdvBVU3SqmKYWu+SkJ7wNVrV7Sqd731IkExThC/XqJJcGVhXCQQ3/WhK3IEUPfKgcVIJzMuqA86M8Gy4mY9caJFFV/GqPlpQc1eINMSD+K74xDgAiVySRuTDia9gRtM0L4eX0At+tblYKSint8Y8Zgp50jb5xiu9Dz2r+a65YR+zDDxmwHDAyiKxHD0lnFFLanxifuQ8sg==
Received: from SI2PR03MB5943.apcprd03.prod.outlook.com (2603:1096:4:147::8) by
 PS1PPFE0A534B0F.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 17 Dec 2026
 11:27:46 +0000
Received: from SI2PR03MB5943.apcprd03.prod.outlook.com
 ([fe80::269b:66ab:b2e8:13af]) by SI2PR03MB5943.apcprd03.prod.outlook.com
 ([fe80::269b:66ab:b2e8:13af%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 11:27:46 +0000
Message-ID: <c13d14a7-5d6c-4f86-b4a5-376998742eb5@amlogic.com>
Date: Thu, 17 Dec 2026 19:27:42 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mmc: meson-gx: Add reset for Response Mode Error Mask
 (RMEM)
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261120-a4_mmc-v1-1-5a84cbcdcace@amlogic.com>
 <CAPx+jO_eMsxU_+CQGkK+wnPhORgH72Gmt-GUxiJbucS5KghrJA@mail.gmail.com>
From: "Rong.Chen@amlogic.com" <Rong.Chen@amlogic.com>
In-Reply-To: <CAPx+jO_eMsxU_+CQGkK+wnPhORgH72Gmt-GUxiJbucS5KghrJA@mail.gmail.com>
X-ClientProxiedBy: SE2P216CA0042.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:116::7) To SI2PR03MB5943.apcprd03.prod.outlook.com
 (2603:1096:4:147::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: SI2PR03MB5943:EE_|PS1PPFE0A534B0F:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0f04c559-5495-4995-9fca-de6e1854be93
request-id: 91e74fd8-63d7-4bd1-ec58-08df5c30c5f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|7416014|366016|376014|22082099003|18002099003|10067099003|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|261021121427099003|261026140227099003|6133799003|4143699003|11063799006|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info: oftXv747wfEgvKeB2fd63eZxLi3OoGw/YYJKxxWhtCiH76NcxNLJV5gYrx+IkiVI7PL8BOZ040dNHNc+4rWNGwVkkT0xNke/ZTrT5sZuO5X3rZISYCHSZZKVfNdC0qc+8lKADVVHLggadPCTT0hgtRfJ+IWAyobryUHeOc7zV/hFxxRSgkVhxFddpqcqXbSfM/NEOwwEIGcws76z3R9+9Rz7AEDdJd4/1OwvN1xq7UpCSOrnNgqtshwCuuQbY8RXfQIF6TKqhMRKPaoH3IxvZK7AUY3rYyPZB5a9uPRDCgXApJEHcKBCnvcQ/uYwUryK8lrbuNGRAAFE7UEYWAJoGY56pTRMt8m9yBQzbzsqBBt2kd0LT0UIvLd2kuTbkvPuOOF91lHBZvtjiAX6YOihofH6OISxeRYnz61gUI8etDDDC/tnCjblUVynp4R11oR0uv4mz8oTVuRiCqbEc9xJy04ib62sNsvKKkt7p1MIuKHgrrOIUp5h0zd7nUyNOrB7kGuCHdrNN2xtnEU0yKOvDe7GQ+vrpVmugwjAr+INh5VtpqgGSd8Q0oDKo7pN6CJExlBuSAFPyGbnav1SNuvw/63nX76G7PFwjHsPktyWQ6MSk4qkyMDdho9ok4uqMmayZ7y09KluYKtJhtzIe6xxcaNMO5EombuKkO1kWNJNdHU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(366016)(376014)(22082099003)(18002099003)(10067099003)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003)(6133799003)(4143699003)(11063799006)(56012099006)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K1pGZm5pb08xNVNoWUd6QlN2K1NaVkh2Y3Q3REcxalY1UEZXVGwwQktZYkVj?=
 =?utf-8?B?M0pjdm15dndVZ2JpS21MaCtlcUVFWWcrZ1ozZno3eENRS2RMUjJkOXZGZXBt?=
 =?utf-8?B?bmZxdFBXd3duSWZLeGNpWGI4ZE9GUWl6cTUrVnRQckYxVko3bnBaM0xvTDZX?=
 =?utf-8?B?KzRlczVTMjlKK05ENHlQeUNEdmZLUkRVRnJ2SGg3M0w5UmZRRzk2UVhMeEFn?=
 =?utf-8?B?Z1JFS3Ztcm9jNkFDamJIVEVaNjVPMlNUYlVWTksxTnZVNEVDaTlEV00wL05j?=
 =?utf-8?B?dUQrYmRXSVJSd1QxcTNDK0ZLZmFVaCtMVW9zT1ZleHNSbklad21jS3NYMzZO?=
 =?utf-8?B?b0NKOWU0NUVrZjc1RVVGUnRuQlQzUFZuMkhOczBHVDNWdjYyOVBwZk5Uby9l?=
 =?utf-8?B?Y1VxeVM1R0dTM2RDQlc3VXdqSmhmN01LbFFib0xIaTV4UW1sUW1FYy9xTWR2?=
 =?utf-8?B?ZGRHRnJ0ZVo3MVR5MEppVnk4dS9uendSRThJeUZzRDh1ZXd4SEw1Z0gyS29Y?=
 =?utf-8?B?bG9Yc0gzMFNVd1ZsSVppNFBteVFWQkpoc21ZRDRCekRrT1VUNlhXSnRHV3Rr?=
 =?utf-8?B?YWlDcWV6bUVVZ2drU0RTSmlkZWhOSDJiR1dkMFhEMWlOeThuTWdlT2t6bGg5?=
 =?utf-8?B?TUtESzN0OFliL1VNN2N0b1JsNk12Yll4MEw1MXVJdU5qQzFFS01zTkhBYzAw?=
 =?utf-8?B?WnB4Q2FINDFmVTdQbjNDNXJQUkhPYUFkUDl2SUcrZWs2REhxeWhjY0FITlZz?=
 =?utf-8?B?T1phSUg0V1gwSFBUVmJRaklZc0lzTGJTdExLbGM1aGdPVUtkcmV5Z1FlY2tM?=
 =?utf-8?B?VCs5Wks0Y3NxcHlJZGVxQmF4ODhteVF2M3VTS0JJTGh3VXpmZnVqam5ycnUv?=
 =?utf-8?B?RVRiRG5qMFQvcXd3YVhlSlpPL1pKdFJxTS9ReC8zcWs4K3JMUlRsNnVqdXlU?=
 =?utf-8?B?LzVEdit6emp6NDhCQ0NRUEtTWlNCN3NBZkkxMFBaemlsZG9wK0dvUVJucTFR?=
 =?utf-8?B?S2dCQWFOYmx1SDVhaGhpTHoyOUR6U1V5RnBkaUw2SDBXazNlY2xwTXNYWlJr?=
 =?utf-8?B?NzlydmVKTUM5S3ZPeGYyZzZ2VEcyTjJhRkU2dHlGRWgyRDFYUkN0ZTAvOVFu?=
 =?utf-8?B?VDI4enlVbDlhbHNtd3JBWVNCWlRoUENROVplTDl1QXFhWVlzZ200MWZDRVN4?=
 =?utf-8?B?SHhYNVVzYnRYZHluWi93UkZGenUxQVhKaEhnS2ZELzVQei80TFE0YXI2UFpk?=
 =?utf-8?B?ZDJoZWNZWDM4aWdxVXR6YU93VStidUF1cUtHeWdNWEcva0w4MlMyRk5JZWEx?=
 =?utf-8?B?NlJCSFl3bGtPdHN0RnNKbU9sSTZ1ZnNOb3JlenBuNXJiQUkxVm1Ib2laM1pJ?=
 =?utf-8?B?MVR3ZjgwUlpNeVdLcFNtNU44OTBmbHRoempaRlpHM2dBVGkyaTEwUHZHNmRz?=
 =?utf-8?B?ZzhMejFYMDN5M05ETElwd0FLZmpFcy9GbTRjTDI0bml1ZWU3VENoekFvUk80?=
 =?utf-8?B?cVdIdTkzaVBGQ3pDV284WmttZExyeVJheENWaEFLWHBKK2lsMlNkRUFpb1VW?=
 =?utf-8?B?VzU1UVkrbUEzcko2TWdsYklYVGZZT0I1akF3N3FxaVVZazZPZFQyN0xNS1ha?=
 =?utf-8?B?RHU1Q2pTMFZwblFiRzZoc0VmSXhySFZYOGhsSGVTRW1tKzNaMDhUNTVsUnBv?=
 =?utf-8?B?TEppQmlRVmswajFCMVdHclh5U0Nrd0RNWnNPSmtJSk5Da0wwZUFhNi9vYWUz?=
 =?utf-8?B?K0plYXo0Q05xQW9abXZaZFFiRjhBczB6WlgyL0ZUeG9xZThLWHJVMDFNT1NG?=
 =?utf-8?B?ckl2UzluZ1h6a3JEaHhZTmVOUXMyODJCN3pQSU1BWThFSWV3Nk5DR250QUFG?=
 =?utf-8?B?UEpuRS90QzBJalBoODFEU1ZtOWp3cHpBTS9ubUJVcHVSRTcxNVlRQXNBTlBq?=
 =?utf-8?B?UXlqckQ5VkF2WVZwOUtrWXRzZDVCNXI4Nnh5SXprclhGZ0VUcU5zMkwrUlBY?=
 =?utf-8?B?QjA3VVNFcGY2SnM4dm53SGwzdDZ5Z09Md3lJcEZYOFV0TU5peU1JUENnM2g3?=
 =?utf-8?B?SDJEQ2NMR0xXazJDUVhOTGtIV2o4L0JPaUgxZDRRVmhkK20zS3o4WmFSN2hQ?=
 =?utf-8?B?czU5c3ZrYmlFMXNNVEx2RGVCSWR3dk0wa09tMDJzMStkNHJ4eFo5eldCZmpK?=
 =?utf-8?B?WlRKTmhuTUQ3aldyN0ZXVmpmTURFeDVWdVlncXdXbHp5ZFhYSkIwVUVvdy9R?=
 =?utf-8?B?WlVDTC9LRjlXdmF6SmdsK1V5azl1YzY3NFFGeWlpNWhEU2gyV1pGVHJMSjJt?=
 =?utf-8?B?a1ovVytVYnlQTm1VWXYzMkNNSWZJNEJ6VXZjYVA0WHl0UFRVeUhyQT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 91e74fd8-63d7-4bd1-ec58-08df5c30c5f7
X-MS-Exchange-CrossTenant-AuthSource: SI2PR03MB5943.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:27:46.2632
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: i1Aul1jBaCHMi3eAz9R1HyTz4r30bUlMcGUFN2IoFc6a5wVwWyya8B1GemmfIGrq9Vt7o9/9SVOR8/t6mPaEyQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PS1PPFE0A534B0F
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_032753_011794_AA7620BE 
X-CRM114-Status: GOOD (  21.78  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVWZmZSwKClRoYW5rcyBmb3IgdGhlIHJldmlldy4KCk9uIDExLzMwLzIwMjYgMTE6NTMgUE0s
IFVsZiBIYW5zc29uIHdyb3RlOgo+IE9uIEZyaSwgTm92IDIwLCAyMDI2IGF0IDY6NTPigK9BTSBS
b25nIENoZW4gdmlhIEI0IFJlbGF5Cj4gPGRldm51bGwrcm9uZy5jaGVuLmFtbG9naWMuY29tQGtl
cm5lbC5vcmc+IHdyb3RlOgo+PiBGcm9tOiBSb25nIENoZW4gPHJvbmcuY2hlbkBhbWxvZ2ljLmNv
bT4KPj4KPj4gRm9yIFQ3IGFuZCBvbGRlciBTb0MgZmFtaWxpZXMsIHRoZSBSTUVNIGhhcyBubyBl
ZmZlY3QuIFN0YXJ0aW5nIGZyb20KPj4gdGhlIFNvQyBmYW1pbHkgQTQsIFJNRU0gYWN0cyBhcyBh
biBpbnRlcnJ1cHQgbWFzayBmb3IgdGhlIGRldmljZSBzdGF0dXMKPj4gZmllbGQgcmVjZWl2ZWQg
aW4gUjEvUjFiIHJlc3BvbnNlcy4KPj4KPj4gQnkgc2V0dGluZyBSTUVNIHRvIHplcm8sIHRoZSBk
ZXZpY2Ugc3RhdHVzIGlzIGlnbm9yZWQsIHRoZXJlYnkKPj4gcHJldmVudGluZyBjb250cm9sbGVy
IGhhbmdzIGNhdXNlZCBieSBzcHVyaW91cyBJUlFzIHVuZGVyIHNwZWNpZmljCj4+IGRldmljZSBz
dGF0ZXMuCj4gSXMgdGhpcyBhIGZpeCBvciBqdXN0IHNvbWV0aGluZyB0aGF0IHNlZW1zIGxpa2Ug
dGhlIHJpZ2h0IHRoaW5nIHRvIGRvPwo+Cj4gSWYgYSBmaXgsIHNob3VsZCBpdCBiZSB0YWdnZWQg
Zm9yIHN0YWJsZSBrZXJuZWxzPwo+ClRoaXMgaXMgYSByZWFsIGZpeCwgbm90IGp1c3QgYSBkZWZl
bnNpdmUgY2hhbmdlLiBXZSBoYXZlIHJlcHJvZHVjZWQKdGhlIGlzc3VlIG9uIEE0IGJhc2VkIHBs
YXRmb3JtczogdW5kZXIgY2VydGFpbiBkZXZpY2Ugc3RhdGVzIHRoZQp1bm1hc2tlZCBkZXZpY2Ug
c3RhdHVzIGJpdHMgaW4gUjEvUjFiIHJlc3BvbnNlcyB0cmlnZ2VyIHNwdXJpb3VzCklSUXMsIHdo
aWNoIGNhbiBoYW5nIHRoZSBjb250cm9sbGVyIGFuZCBwcmV2ZW50IGRhdGEgZnJvbSBiZWluZwpk
cml2ZW4gb3V0IG9uIHRoZSBkYXRhIGxpbmVzLgoKVGhlIFJNRU0gYml0IGlzIG1lYW5pbmdsZXNz
IG9uIFQ3IGFuZCBvbGRlciBTb0MgZmFtaWxpZXMsIGJ1dCBzdGFydGluZwp3aXRoIEE0IGl0IGlz
IGRlZmluZWQgYXMgYW4gaW50ZXJydXB0IG1hc2sgZm9yIHRoZSBkZXZpY2Ugc3RhdHVzCmZpZWxk
IGluIFIxL1IxYiByZXNwb25zZXMuIFRoZSBidWcgdGhlcmVmb3JlIG9ubHkgZXhpc3RzIG9uIEE0
IGFuZApuZXdlciBTb0NzLCBhbmQgdGhlcmUgaXMgbm8gaGlzdG9yaWNhbCBrZXJuZWwgY29tbWl0
IHRoYXQgaW50cm9kdWNlZAppdCwgc28gYSBGaXhlczogdGFnIGRvZXMgbm90IGFwcGx5IGhlcmUu
CgpJIHdpbGwgcmVzZW5kIGEgdjIgd2l0aDoKIMKgIC0gYSBjbGVhcmVyIGRlc2NyaXB0aW9uIG9m
IHRoZSByZXByb2R1Y2VkIGZhaWx1cmUgYW5kIHRoZSByb290IGNhdXNlCiDCoCAtIGEgQ2M6IHN0
YWJsZSB0YWcKPiBLaW5kIHJlZ2FyZHMKPiBVZmZlCj4KPj4gU2lnbmVkLW9mZi1ieTogUm9uZyBD
aGVuIDxyb25nLmNoZW5AYW1sb2dpYy5jb20+Cj4+IC0tLQo+PiAgIGRyaXZlcnMvbW1jL2hvc3Qv
bWVzb24tZ3gtbW1jLmMgfCA0ICsrKysKPj4gICAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25z
KCspCj4+Cj4+IGRpZmYgLS1naXQgYS9kcml2ZXJzL21tYy9ob3N0L21lc29uLWd4LW1tYy5jIGIv
ZHJpdmVycy9tbWMvaG9zdC9tZXNvbi1neC1tbWMuYwo+PiBpbmRleCA0OWRmMzNiYmQ4ZTUuLjlk
OWIwMGIxOTliNiAxMDA2NDQKPj4gLS0tIGEvZHJpdmVycy9tbWMvaG9zdC9tZXNvbi1neC1tbWMu
Ywo+PiArKysgYi9kcml2ZXJzL21tYy9ob3N0L21lc29uLWd4LW1tYy5jCj4+IEBAIC0xMTMsNiAr
MTEzLDcgQEAKPj4gICAjZGVmaW5lIFNEX0VNTUNfQ01EX1JTUDEgMHg2MAo+PiAgICNkZWZpbmUg
U0RfRU1NQ19DTURfUlNQMiAweDY0Cj4+ICAgI2RlZmluZSBTRF9FTU1DX0NNRF9SU1AzIDB4NjgK
Pj4gKyNkZWZpbmUgU0RfRU1NQ19DTURfUk1FTSAweDE1MAo+Pgo+PiAgICNkZWZpbmUgU0RfRU1N
Q19SWEQgMHg5NAo+PiAgICNkZWZpbmUgU0RfRU1NQ19UWEQgMHg5NAo+PiBAQCAtMTA4Niw2ICsx
MDg3LDkgQEAgc3RhdGljIHZvaWQgbWVzb25fbW1jX2NmZ19pbml0KHN0cnVjdCBtZXNvbl9ob3N0
ICpob3N0KQo+PiAgICAgICAgICBjZmcgfD0gQ0ZHX0VSUl9BQk9SVDsKPj4KPj4gICAgICAgICAg
d3JpdGVsKGNmZywgaG9zdC0+cmVncyArIFNEX0VNTUNfQ0ZHKTsKPj4gKwo+PiArICAgICAgIC8q
IGlnbm9yZSBzdGF0dXMgaW4gcmVzcG9uc2UgKi8KPj4gKyAgICAgICB3cml0ZWwoMHgwLCBob3N0
LT5yZWdzICsgU0RfRU1NQ19DTURfUk1FTSk7Cj4+ICAgfQo+Pgo+PiAgIHN0YXRpYyBpbnQgbWVz
b25fbW1jX2NhcmRfYnVzeShzdHJ1Y3QgbW1jX2hvc3QgKm1tYykKPj4KPj4gLS0tCj4+IGJhc2Ut
Y29tbWl0OiBkMjYxNjcyNGUwMTEzMjM3NmM3ODg3MmI4MzI0ZjM4NjU5YWY5ZjI4Cj4+IGNoYW5n
ZS1pZDogMjAyNjExMjAtYTRfbW1jLWRkNGI5YjM2Y2IwMAo+Pgo+PiBCZXN0IHJlZ2FyZHMsCj4+
IC0tCj4+IFJvbmcgQ2hlbiA8cm9uZy5jaGVuQGFtbG9naWMuY29tPgo+PgpLaW5kIHJlZ2FyZHMs
ClJvbmcgQ2hlbgo+IF9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCj4gbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKPiBsaW51eC1hbWxvZ2ljQGxpc3RzLmlu
ZnJhZGVhZC5vcmcKPiBodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LWFtbG9naWMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LWFtbG9naWMK
