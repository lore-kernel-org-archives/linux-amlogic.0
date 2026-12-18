Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847B7606A693
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 12:41:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MuwMEdE3;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=bFhWbF0t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cTVKbxdhc26SBW4CWGPcxIN5peYew/TaiGww0RFSSsc=; b=MuwMEdE38FykRnpU33yJuMHqPM
	pwE2aCse2ZOTbI/sRXa9h3MJKERw8r9dEguLZ1OdmzlsNPRpZtSUsgcIA1PmqDdd1NQZ/Jz7woGu/
	WuMBDzALch4Nq22mmGofH1gpX9cZBNFR85AkjHiHs65NSA3txYr6qthLlMPDaqv/e7ZfCSEN1hTbc
	YFAMinEDUiZAuy3MD3i08kFqik0R74z5/hw9Nke2K8NmZ+dhEebZy4POyRSj5epj6Pq14uksFOhUJ
	qTbbCOCm31Wu8BQCl4FP/aDVMwLyhMea0O8TO4symFwuuZ/S2lGAreyO0PB2SiEWX3BEtYPD+TzVK
	Gb1wbEXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXH8-00000002RG2-1nDq;
	Fri, 18 Dec 2026 12:41:30 +0000
Received: from mail-japanwestazlp170120003.outbound.protection.outlook.com ([2a01:111:f403:c406::3] helo=OS8PR02CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXGw-00000002RF6-2OiL;
	Fri, 18 Dec 2026 12:41:29 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ga+szhVEyOypR8dFcTutKn5EzVofyJQ5zw+5e6+Bh/OxjuJXFhnsMdRRpIHsRNLjpJg9KMPYSgoAgkDpZ9cw4QDpys21o0jDKwvPZ4/hx+r/pXvT1LClDoazdC+4i6vHx+vzXfUL0pcA20L88Zx5ODKvIL3gB3lOXL8xpQpw0J+q1dsw45bv7lq+zkil1Rm2+3hYPq78Bo9gIdaHu5vXOmiwEuPFTDRjbL/n/JjOnM412ezNTdQeFyQE4W8Wg5IcdiZWq4QyfhYI6Zh6nBPOfRxIfU1FEo8QNYehvkuaY2LbcBt67quamcUK66993GzwhXu1DXxPXeCgOyFwbrusKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Bm9OXERr441yIJupS5vKlB1JTrIp2r0DORZcd1kZn8s=;
 b=mQHrNai25ic3p/piwQzgnjLBMtV0NdU1E3xB462jYUF8O8aGsJbRPmtTfjnnePC36EIAaL0Ns5HwR7xwWA9o3/ydgKAR6BJT/5IYuhFT38aJVlevKpqepBfjOGSWv/nrSBITwIwRwjde4WX9RBp5B70DRJU8jifje3kUJMHmAUxIUU9rL2hPGQGtEml7HzXg04Lok+fablDalv2PlRFftqcthbrXA8PCIAD/1DIWkKDZcKLRvieuKB5D4GzhAy97iy62vOsoMUdFjKDcdloZaa7SmPBX1ru4ipifamVdH0Ko9NIpJtVNdsTirgeldGLqN6r9wqjh/T+yma4k0hInRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Bm9OXERr441yIJupS5vKlB1JTrIp2r0DORZcd1kZn8s=;
 b=bFhWbF0tLLFXkiQJi2YpC2e9Hqfn5WOQcxeOw7qM76aDVfcNDbg34siAi/98UIC2Dzojpq7AfNsmzQ66NiNo7hZU5XoCcRvV+q1zMRWJLOu4n/iFqFFdco7ctbeq5B6L4EXUQCFjfDto50Ykmnxj3BIF872/qlhG6dYY07AxNL0UESpPtRvi9U+HNdGoQJtgZHDX1rxxCXtJlJRphdDwKb0J68R818oqjHCU7tjl8JPhdHQFzAC7ka3MHhn2kYQQXcS3u0wekb7LDLu0dHUWzk3PBpNj6MslBPGPhBY19Ojdhc5Q4kFVIqQrnFyIu/GS2Iz/T4c1jFABaF68uyYSIA==
Received: from TYZPR03MB7396.apcprd03.prod.outlook.com (2603:1096:400:426::11)
 by SG2PR03MB6610.apcprd03.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 12:41:11 +0000
Received: from TYZPR03MB7396.apcprd03.prod.outlook.com
 ([fe80::40a1:563f:b017:5fb0]) by TYZPR03MB7396.apcprd03.prod.outlook.com
 ([fe80::40a1:563f:b017:5fb0%7]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 12:41:10 +0000
Message-ID: <1aac87a1-3852-4f86-8a7c-73d0ce66bc84@amlogic.com>
Date: Fri, 18 Dec 2026 20:41:05 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] drm/meson: Add RDMA channel support
To: Neil Armstrong <neil.armstrong@linaro.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
From: Ao Xu <ao.xu@amlogic.com>
In-Reply-To: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
X-ClientProxiedBy: TPYP295CA0060.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:8::19) To TYZPR03MB7396.apcprd03.prod.outlook.com
 (2603:1096:400:426::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB7396:EE_|SG2PR03MB6610:EE_
X-MS-PublicTrafficType: Email
client-request-id: e7a7eb45-77a1-49f8-b14c-5ac067d06931
request-id: 99d40f32-5da0-4db1-8e91-08df5d0431c3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|376014|7416014|42112799006|1800799024|11063799006|56012099006|261009223027099003|6133799003|921020|22082099003|18002099003|261021123027099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: RE0R0gzzLFYP+YRrNE92S83VTUGJ/sxUCPffertVZLH/Hb2VQLS1574paUck5BOluXT1/oUJ6sTLyd5wyWohNxxLseqviP+scyhEh2K+2+sDzH9XiOGA5tivCeT5UQwpWm8UTy6/CPL0F5/Ap2Px7cGlW0OfntJeyXMMsN9LiVPEH5l7l+8FFEyzaYWkXP0z+oZoJugqoJ9Y7ygRJRWDiHlPcK+PWFgVtQQdXOSnxAqkeihL/KWPrEYMAU28clIdjsfflbdQn3i1ZiDkLZoLifi2j5ZwV4MvXnWCQmWbq4MQA3hH0e53Nb1WjC9JRPT742ZkSY9pbBPnxnmcIUBnyazeI4ZaDny8lJ98yKnjVHuv9zb3km+SOYrt5aIwpWp/18zcoGyOqbR6HroadebPn2ted3f/6X+5nOS0SpZ0WdxmGrszZNOp+I82KtYaqeP3Q3B8kVVTG1l5kGJUkOfO0PA+EZwahtmzqaoQCiDS/Eh/uAQJ2bxyawa4eVvi+KcFLAigGiY2yXzLYINgQowv+kCMpss9D2QYQt2B+cbXUmIlZpcA5OxxsYb1mg0MWIPj4JBOdbEX4z8J4ofqef+5foyV/R5LoieID26xa+Lulc23G5BGPjizrkQ8gHlRhvb/G6AXESeJ19Nh9y2Ru2wKY6iZuQq99pz2D+wLEPEbtboof0NCzHsPZX9G4voijEy9Ii9CTqKUuGbli8kPMhty/w==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(42112799006)(1800799024)(11063799006)(56012099006)(261009223027099003)(6133799003)(921020)(22082099003)(18002099003)(261021123027099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261022075727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y1BxMlhiekhtaXZ2YjRoSnY4OUlNSTZrWWtuY3BBcGtXMnBMWjI3WFl4Z1R2?=
 =?utf-8?B?UGVkTndUTzAzN0NtcnUyTVM1OUR1eUxPbGh0ZzUzdVUrYmdtcEtMQThwcmFm?=
 =?utf-8?B?VERoK2F4cEswMStOZld4cFQyNGdLZ2RwU2ZMMXoyWFAvVE91VkNQcVZETStE?=
 =?utf-8?B?Z1NQZ2l4dzVISGc2dG9tZEQ1NXFaYkIzaC9IUjB4Q2NiYklNUzFrLzNyYlZF?=
 =?utf-8?B?bDBHYmhXRkRNdnVLUGwrOUZSUk9UWDlNM0NINXU1Vmd6RjIyLzVma0ZURjg1?=
 =?utf-8?B?ck05WE1VaVlNcFpIZ0Qrc1hJa0FocmJDMkZmamEwNjl5WENqeDRDb1FCTkt1?=
 =?utf-8?B?MEZQOTZ1UkpsWXhlNy80ZEZQOVdLMzVMRURyUVNnaXNnQnlBVDlQdkdTRlUr?=
 =?utf-8?B?ZWZDUnIyamxpa2lJZHVWS2JianNyMXk4M3kxcDN4b2pnNHA5Tjc2cEdCOTB2?=
 =?utf-8?B?WVJsdU9NL08vcytuaTlCYmJmUTl3cTJnS2duNFRIV0EvSGh1bVo2UGhLTHpm?=
 =?utf-8?B?MHFJTnhWK3phTHRpekEvRzdoazF5NUtPdVh6M2psUnJlMk9uK1JSM01iNW9N?=
 =?utf-8?B?ZmdLYzJVaW9XMk5rSUVSY2xMckl2ZGlRckg2a3d5OTVVMWtxaDJJNzRhbUxn?=
 =?utf-8?B?blpyc21mZWxPUGZlbWhKUFYvcy9Wd3lJTDIwSFdPWVJCRXhpMzBoNDVtUCtR?=
 =?utf-8?B?ZE1VaDhxaFpUOWh1TTJDQmh2VHcyYkY2TmJCL2xaUlNBWnErdmk2MlBYMnhk?=
 =?utf-8?B?dEtTN1dBMndqbXhBOGU5WWV5MjU1eUZSVS92VHd2bGdPYkt6Z3VzaXl3WWpR?=
 =?utf-8?B?S0VsK1FTT2lDNnRsYlJVZWZqY2g4VzJpbWc4TEltUHJCUFhSV09ycjlSQlN0?=
 =?utf-8?B?VW03VC9yVllWNkNEL21QSmVDQXpLMFhrYlNvdUlBSGJHVnhpQjJ0eFVhRHM2?=
 =?utf-8?B?aDFxNVpmd2YxSHJDY0Q0YmRqVnMzUmpwbTJRQkE1c2xabStDQU5HVVdURnhx?=
 =?utf-8?B?azhLdEg3aldYN1ZzaGJvKzUwNVpObVpTdUh2d01pWWo5ZCs3NmRjd0JYdDRw?=
 =?utf-8?B?V3FyM1Axdk9XZkQxWTc1NFJ3c3lGd0xlZnZ1dUNHdXVTTlZRVTMrYmsvQzBV?=
 =?utf-8?B?ZWFabGliaU5qMFBiekU2YWJVSTFYeWt2Wmd6TU9PNFF0MTlqWjZRNVh5Uk41?=
 =?utf-8?B?SG5yMEhZY1owOHNlZkY5cElRVGFxeTdEcHozUzVybmxSZkRmMnJRcnN6RXo5?=
 =?utf-8?B?TXh4RC9EWktnSW1sSFdhUkxqaTRpVmdmVHNqSWNKN1p0Z0pCUW40TmNZY2Ju?=
 =?utf-8?B?ZHBON2ZoakN5dXcwdHNCYm1LRzY4N2k4TVZBMVMrUmxObk9TODVmZmRzSDha?=
 =?utf-8?B?amwvWGFUZEFuV2ZPL2RnL3Q3OEFHeENkT201Yi85M3FuN0E2Rnk3SEpVUGVi?=
 =?utf-8?B?cDJQWEVHOWRlM3JLYVY3Q2F4M1VZQlRhbTN2THR0eVJvaHg5YzlMdFI3amhG?=
 =?utf-8?B?M2dCeDhFek5HLzZIL1VaK29TSTJhaUw3bVhHSDVGc1NUaDA2aDVhdlhNUWZq?=
 =?utf-8?B?K2U0UE1xSUxFTUJkVjhMZnZYVnFMR0xJNnJFT01JWHZUQ1NGVzd6OWJycmpv?=
 =?utf-8?B?dHU3VWtPUmQzcXIxTTNzS3g0ZndTVEs0c3QwOUljYURUWjN3VGgxejhwZGV1?=
 =?utf-8?B?LzVpaVZqdGdCOGRvVG9ieHJ0QzBjNUhNOWpsb2hkam9uclJCV2VCNU9ZZ1Vs?=
 =?utf-8?B?MFNBUzBQZ1dZMTRva2JFcGV6eGFiL01WR0V6aVIrRUo1a0laQ2JlcHZDZHVm?=
 =?utf-8?B?UTFTbTdLOVpLR2J3OW5oQzI0V3pmbEJ4aDV0bW1lajhrZThORWRSb2ZxMVgx?=
 =?utf-8?B?N3BlQm81N2JlbVg1cEJmMXEzWkZQUUpWYmV1RnVZTnlwbUNhS2FYUzRaOG0v?=
 =?utf-8?B?SXVCSXBtTllmZ1poOXI5RXFJRml0dmhWRmdwbHl5UER6ZC9aaXVFMmJ3dEdz?=
 =?utf-8?B?eWVJUVY2Q0ttd1dLYVhucG5QUXJmTzdrZm9NbDNZdzBNRm9hemYyUWtyOER5?=
 =?utf-8?B?UlZiN0pVWFUyQjJJdUVEYmtneXFUbU10L1JqcFhkRlBoUFNvOTJPSkVhdWVm?=
 =?utf-8?B?eVFvYmdhelhoU0ZwUVlIL1hYemh2SS84UFc4RTBISC9QeGlvdDNsYnN4akJL?=
 =?utf-8?B?TW1OeTRZY21yc1RIMk53WVM4U2laL2NkZFJLQ0tGcTNZdmowUTl0aU9sSFF6?=
 =?utf-8?B?b3JGaHFmamVtbzVjNTYzay9lUk5mNVlGbmw4V1JJWC9NZ2prcjJqMG1lcFlC?=
 =?utf-8?B?MzZJU2VROXlFWnpGZTZGblNydUNmdVNRb0xjRnhzbU12TEhQenpWUT09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 99d40f32-5da0-4db1-8e91-08df5d0431c3
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB7396.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:41:10.7609
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4Py0NyQ6Keoh4DL7pTp/+P2ri8rxsT8ZB1T4yfEPsiOlP6VlgepBb4wrN7x5PTOeqFr5y2U68GbsvxTRQ9p5KA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SG2PR03MB6610
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_044127_024312_980778E5 
X-CRM114-Status: GOOD (  13.90  )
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
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U29ycnksIHBsZWFzZSBpZ25vcmUgdGhpcyBwYXRjaCBzZXJpZXMuIFRoZSBzdWJzZXF1ZW50IFJE
TUEgYW5kIFZQVSAKcGlwZWxpbmUgcmVmYWN0b3Jpbmcgd2lsbCBiZSBjb21iaW5lZCBpbnRvIGEg
c2luZ2xlIHBhdGNoIHNlcmllcy4KCuWcqCAyMDI2LzEyLzE4IDE2OjA5LCBBbyBYdSB2aWEgQjQg
UmVsYXkg5YaZ6YGTOgo+IFsgRVhURVJOQUwgRU1BSUwgXQo+Cj4gSGkgYWxsLAo+Cj4gVGhpcyBz
ZXJpZXMgYWRkcyBSRE1BIChSZWdpc3RlciBETUEpIGNoYW5uZWwgbWFuYWdlbWVudCBzdXBwb3J0
IGZvciB0aGUKPiBBbWxvZ2ljIE1lc29uIFZQVSBkcml2ZXIsIGFsb25nIHdpdGggdGhlIG5lY2Vz
c2FyeSBkZXZpY2UgdHJlZSBiaW5kaW5ncwo+IGFuZCBEVFMgdXBkYXRlcy4KPgo+IFRoZSBBbWxv
Z2ljIFZQVSBlbWJlZHMgYSBSZWdpc3RlciBETUEgZW5naW5lIHRoYXQgY2FuIHJlcGxheSByZWdp
c3Rlcgo+IHdyaXRlcyBvbiBWU1lOQyBldmVudHMuIE9uIEdYIGFuZCBHMTIgU29DcywgdGhlIFJE
TUEgY29tcGxldGlvbiBpbnRlcnJ1cHQKPiBpcyBhIHNlcGFyYXRlIEdJQyBTUEkgKFNQSSA4OSkg
aW4gYWRkaXRpb24gdG8gdGhlIGV4aXN0aW5nIFZFTkMgVlNZTkMKPiBpbnRlcnJ1cHQgKFNQSSAz
KS4gVGhlIGN1cnJlbnQgYmluZGluZyByZXN0cmljdHMgdGhlIFZQVSBub2RlIHRvIGEgc2luZ2xl
Cj4gaW50ZXJydXB0LCBhbmQgdGhlIGRyaXZlciBoYXMgbm8gaW5mcmFzdHJ1Y3R1cmUgdG8gbWFu
YWdlIFJETUEgY2hhbm5lbHMuCj4KPiBTaWduZWQtb2ZmLWJ5OiBBbyBYdSA8YW8ueHVAYW1sb2dp
Yy5jb20+Cj4gLS0tCj4gQW8gWHUgKDUpOgo+ICAgICAgICBkdC1iaW5kaW5nczogZGlzcGxheTog
bWVzb24tdnB1OiBhbGxvdyBSRE1BIGludGVycnVwdAo+ICAgICAgICBkcm0vbWVzb246IEFkZCBS
RE1BIGNoYW5uZWwgbWFuYWdlbWVudAo+ICAgICAgICBkcm0vbWVzb246IEFkZCBSRE1BIHJlZ2lz
dGVyIGJ1ZmZlciBtYW5hZ2VtZW50Cj4gICAgICAgIGRybS9tZXNvbjogQWRkIFJETUEgY2hhbm5l
bCBoYXJkd2FyZSBjb25maWd1cmF0aW9uCj4gICAgICAgIGFybTY0OiBkdHM6IGFtbG9naWM6IGFk
ZCBSRE1BIGludGVycnVwdCB0byBWUFUgbm9kZXMKPgo+ICAgLi4uL2JpbmRpbmdzL2Rpc3BsYXkv
YW1sb2dpYyxtZXNvbi12cHUueWFtbCAgICAgICAgfCAgMTEgKy0KPiAgIGFyY2gvYXJtNjQvYm9v
dC9kdHMvYW1sb2dpYy9tZXNvbi1nMTItY29tbW9uLmR0c2kgIHwgICA0ICstCj4gICBhcmNoL2Fy
bTY0L2Jvb3QvZHRzL2FtbG9naWMvbWVzb24tZ3guZHRzaSAgICAgICAgICB8ICAgNCArLQo+ICAg
ZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX2Rydi5oICAgICAgICAgICAgICAgICAgfCAgIDIg
Kwo+ICAgZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX3JkbWEuYyAgICAgICAgICAgICAgICAg
fCA2MDEgKysrKysrKysrKysrKysrKysrKysrCj4gICBkcml2ZXJzL2dwdS9kcm0vbWVzb24vbWVz
b25fcmRtYS5oICAgICAgICAgICAgICAgICB8ICAzNCArLQo+ICAgNiBmaWxlcyBjaGFuZ2VkLCA2
NTIgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKPiAtLS0KPiBiYXNlLWNvbW1pdDogNGVj
NmJjODBjY2UxNTM0ZmUwMmFkMTBmMDMxYTQ3OTUyYjdhZmZhNwo+IGNoYW5nZS1pZDogMjAyNjEy
MTgtbWVzb24tcmRtYS1mMTIxMzFjZTM1YjEKPgo+IEJlc3QgcmVnYXJkcywKPiAtLQo+IEFvIFh1
IDxhby54dUBhbWxvZ2ljLmNvbT4KPgo+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2lj
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9saW51eC1hbWxvZ2ljCg==
